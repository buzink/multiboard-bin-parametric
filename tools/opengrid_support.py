#!/usr/bin/env python3
"""Mark the slots of the openGrid snaps in a 3MF file as places without support.

    python3 tools/opengrid_support.py file.3mf        # change the file in place

A snap has a 0.6 mm slot behind every spring. The part above a slot is a bridge of 12 mm that rests on both
sides, so it prints without support; support in the slot could never be removed. Bambu Studio leaves the slots
empty by itself, but then warns about "unsupported overhangs". A support blocker on each of these bridges tells
it that they are meant to be like this. The support below the snaps does not change.

The generators call add_support_blockers(). This file is the same in the round and the rectangular bin repository.
"""
import os
import re
import sys
import uuid
import zipfile

PITCH = 28       # mm between two openGrid cells
THICKNESS = 6.8  # mm that a snap sticks out of the bin
TIP = 12.4       # half width of the end of a snap
TOP_TAB = 13.2   # from the middle of a Directional snap to the end of its large tab
# Height of the bridges above the middle of a snap: above the bottom slot, and above the top slot (Symmetric only).
BRIDGES = ((-11.3, -9.8), (11.5, 12.9))
HALF_WIDTH = 6.4


def snap_centers(points):
    """[(y, z, is_top_row), ...] and the x of the end of the snaps. The snaps point to +x."""
    end = max(p[0] for p in points)
    tips = [p for p in points if p[0] > end - 0.01]
    left, right = min(p[1] for p in tips), max(p[1] for p in tips)
    top = max(p[2] for p in points if p[0] > end - THICKNESS + 2) - TOP_TAB
    bottom = min(p[2] for p in tips)
    found = []
    for row in range(int((top - bottom) / PITCH) + 1):
        for column in range(round((right - left - 2 * TIP) / PITCH) + 1):
            y, z = left + TIP + column * PITCH, top - row * PITCH
            if any(abs(p[1] - y) < TIP + 0.1 and abs(p[2] - z) < TIP + 0.1 for p in tips):
                found.append((y, z, row == 0))
    return found, end


def box(low, high):
    vertices = [(x, y, z) for x in (low[0], high[0]) for y in (low[1], high[1]) for z in (low[2], high[2])]
    faces = [(0, 1, 3), (0, 3, 2), (4, 6, 7), (4, 7, 5), (0, 4, 5), (0, 5, 1), (2, 3, 7), (2, 7, 6), (0, 2, 6), (0, 6, 4),
             (1, 5, 7), (1, 7, 3)]
    return vertices, faces


def blockers(points):
    centers, end = snap_centers(points)
    return [box((end - THICKNESS + 0.1, y - HALF_WIDTH, z + low), (end + 0.5, y + HALF_WIDTH, z + high))
            for y, z, top_row in centers for low, high in (BRIDGES[:1] if top_row else BRIDGES)]


def add_support_blockers(path):
    """Add the blockers to every object in the 3MF. Returns their number."""
    with zipfile.ZipFile(path) as archive:
        entries = [(info, archive.read(info)) for info in archive.infolist()]
    data = {info.filename: content for info, content in entries}
    root = data["3D/3dmodel.model"].decode("utf-8")
    config = data["Metadata/model_settings.config"].decode("utf-8")
    if 'subtype="support_blocker"' in config:
        raise ValueError(f"{path} already has support blockers")
    next_id = max(int(i) for i in re.findall(r'<(?:\w+:)?object [^>]*?\bid="(\d+)"', root + "".join(
        content.decode("utf-8") for name, content in data.items() if name.startswith("3D/Objects/")))) + 1
    total = 0
    for name in sorted(n for n in data if n.startswith("3D/Objects/") and n.endswith(".model")):
        model = data[name].decode("utf-8")
        points = [tuple(float(re.search(rf'\b{axis}="([^"]+)"', v).group(1)) for axis in "xyz")
                  for v in re.findall(r"<(?:\w+:)?vertex [^>]*>", model)]
        component = re.search(rf'<((?:\w+:)?)component [^>]*path="/{re.escape(name)}"[^>]*/>', root)
        part_id = re.search(r'objectid="(\d+)"', component.group(0)).group(1)
        prefix = component.group(1)
        extra_objects, extra_components, extra_parts = [], [], []
        for vertices, faces in blockers(points):
            extra_objects.append(
                f'<{prefix}object id="{next_id}" type="model"><{prefix}mesh><{prefix}vertices>'
                + "".join(f'<{prefix}vertex x="{x:.4f}" y="{y:.4f}" z="{z:.4f}"/>' for x, y, z in vertices)
                + f"</{prefix}vertices><{prefix}triangles>"
                + "".join(f'<{prefix}triangle v1="{a}" v2="{b}" v3="{c}"/>' for a, b, c in faces)
                + f"</{prefix}triangles></{prefix}mesh></{prefix}object>")
            extra_components.append(re.sub(r'UUID="[^"]*"', f'UUID="{uuid.uuid4()}"',
                                           component.group(0).replace(f'objectid="{part_id}"', f'objectid="{next_id}"')))
            matrix = re.search(rf'<part id="{part_id}".*?(<metadata key="matrix"[^>]*/>)', config, re.S).group(1)
            extra_parts.append(f'\n    <part id="{next_id}" subtype="support_blocker">\n'
                               f'      <metadata key="name" value="No support in the slot"/>\n      {matrix}\n    </part>')
            next_id += 1
        model = re.sub(r"(</(?:\w+:)?resources>)", lambda m: "".join(extra_objects) + m.group(1), model, count=1)
        root = root.replace(component.group(0), component.group(0) + "".join(extra_components))
        config = re.sub(rf'(<part id="{part_id}".*?</part>)', lambda m: m.group(1) + "".join(extra_parts), config, count=1, flags=re.S)
        data[name] = model.encode("utf-8")
        total += len(extra_objects)
    data["3D/3dmodel.model"], data["Metadata/model_settings.config"] = root.encode("utf-8"), config.encode("utf-8")
    temporary = f"{path}.tmp"
    with zipfile.ZipFile(temporary, "w", zipfile.ZIP_DEFLATED) as archive:
        for info, _ in entries:
            archive.writestr(info.filename, data[info.filename])
    os.replace(temporary, path)
    return total


if __name__ == "__main__":
    for file in sys.argv[1:]:
        print(f"{file}: {add_support_blockers(file)} support blockers")

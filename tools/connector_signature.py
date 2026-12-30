"""Compare connectors with the official models by shooting rays through both.

A signature is, for a fixed grid of rays in all three directions, the stretches in mm where the ray is
inside the part. Two parts with the same signature have the same shape at every place the rays pass. The
signatures of the official models are stored in tests/official_connectors.json, so the tests do not need
the third-party files themselves.

Everything is measured in the mount frame: x = out of the back of the bin (0 = the back), y = sideways,
z = up. Only the Python standard library is used. This file is the same in the round and the rectangular
bin repository.
"""
import struct
import xml.etree.ElementTree as ET
import zipfile
from math import ceil, sqrt

STEP = 0.9  # mm between rays


def load_mesh(path):
    """Triangles of a binary or ASCII STL, or of all parts in a 3MF file."""
    if str(path).lower().endswith(".3mf"):
        ns = "{http://schemas.microsoft.com/3dmanufacturing/core/2015/02}"
        with zipfile.ZipFile(path) as archive:
            triangles = []
            for name in archive.namelist():
                if name.endswith(".model"):
                    for mesh in ET.fromstring(archive.read(name)).iter(f"{ns}mesh"):
                        points = [tuple(float(v.get(k)) for k in "xyz") for v in mesh.iter(f"{ns}vertex")]
                        triangles += [tuple(points[int(t.get(k))] for k in ("v1", "v2", "v3"))
                                      for t in mesh.iter(f"{ns}triangle")]
        if triangles:
            return triangles
        raise ValueError(f"no mesh in {path}")
    with open(path, "rb") as stl:
        data = stl.read()
    count = struct.unpack_from("<I", data, 80)[0] if len(data) >= 84 else -1
    if len(data) == 84 + 50 * count:
        return [(f[3:6], f[6:9], f[9:12]) for f in struct.iter_unpack("<12f2x", data[84:])]
    points = [tuple(map(float, line.split()[1:4])) for line in data.decode().splitlines()
              if line.lstrip().startswith("vertex")]
    return [tuple(points[i:i + 3]) for i in range(0, len(points), 3)]


def transform(triangles, matrix):
    """matrix: three rows [a, b, c, shift]."""
    return [tuple(tuple(r[0] * p[0] + r[1] * p[1] + r[2] * p[2] + r[3] for r in matrix) for p in t)
            for t in triangles]


def grid(low, high, shift=0):
    count = max(1, ceil((high - low) / STEP))
    # The odd shift keeps rays off the flat faces and the middle of the part.
    return [low + (high - low) * (i + 0.41) / count + shift for i in range(count)]


def rays(triangles, axis, window, shift=(0, 0)):
    """{(i, j): [[in, out], ...]} for rays along axis through the window [[x0, x1], [y0, y1], [z0, z1]]."""
    u, v = [a for a in range(3) if a != axis]
    us, vs = grid(*window[u], shift[0]), grid(*window[v], shift[1])
    hits = {(i, j): [] for i in range(len(us)) for j in range(len(vs))}
    du, dv = (window[u][1] - window[u][0]) / len(us), (window[v][1] - window[v][0]) / len(vs)
    for a, b, c in triangles:
        umin, umax = min(a[u], b[u], c[u]), max(a[u], b[u], c[u])
        vmin, vmax = min(a[v], b[v], c[v]), max(a[v], b[v], c[v])
        if umax < us[0] or umin > us[-1] or vmax < vs[0] or vmin > vs[-1]:
            continue
        area = (b[u] - a[u]) * (c[v] - a[v]) - (c[u] - a[u]) * (b[v] - a[v])
        if abs(area) < 1e-12:
            continue
        for i in range(max(0, ceil((umin - us[0]) / du)), min(len(us) - 1, int((umax - us[0]) / du)) + 1):
            for j in range(max(0, ceil((vmin - vs[0]) / dv)), min(len(vs) - 1, int((vmax - vs[0]) / dv)) + 1):
                p, q = us[i], vs[j]
                s = ((p - a[u]) * (c[v] - a[v]) - (c[u] - a[u]) * (q - a[v])) / area
                t = ((b[u] - a[u]) * (q - a[v]) - (p - a[u]) * (b[v] - a[v])) / area
                if s >= 0 and t >= 0 and s + t <= 1:
                    hits[i, j].append((a[axis] + s * (b[axis] - a[axis]) + t * (c[axis] - a[axis]), area > 0))
    low, high = window[axis]
    result = {}
    for key, found in hits.items():
        spans, depth, start = [], 0, 0
        for position, upward in sorted(found):
            # Count the surfaces going in and out, so touching or overlapping bodies stay one stretch.
            before, depth = depth, depth + (1 if upward else -1)
            if before == 0:
                start = position
            elif depth == 0:
                lo, hi = sorted((start, position))
                if min(hi, high) - max(lo, low) > 0.005:
                    spans.append([max(lo, low), min(hi, high)])
        result[key] = spans
    return result, us, vs


def complement(spans, low, high):
    out, position = [], low
    for a, b in spans:
        if a - position > 0.005:
            out.append([position, a])
        position = max(position, b)
    if high - position > 0.005:
        out.append([position, high])
    return out


def remove(spans, low, high):
    return [s for a, b in spans for s in ([a, min(b, low)], [max(a, high), b]) if s[1] - s[0] > 0.005]


def signature(triangles, window, bore=0, negative=False, shift=(0, 0)):
    """Signature of the part inside the window. bore: radius in mm around the middle that is not compared.
    negative: the triangles are the hole itself instead of the material around it."""
    result = []
    for axis in range(3):
        found, us, vs = rays(triangles, axis, window, shift)
        rows = []
        for (i, j), spans in sorted(found.items()):
            if negative:
                spans = complement(spans, *window[axis])
            if bore:
                if axis == 0:
                    if us[i] ** 2 + vs[j] ** 2 < bore ** 2:
                        spans = []
                elif abs(vs[j]) < bore:  # the other direction across the bore
                    half = sqrt(bore ** 2 - vs[j] ** 2)
                    spans = remove(spans, -half, half)
            rows.append([round(value, 3) for span in spans for value in span])
        result.append(rows)
    return result


def length(spans):
    return sum(b - a for a, b in spans)


def difference(first, second):
    """Length in mm that is in only one of two lists [in, out, in, out, ...]."""
    a, b = (list(zip(s[::2], s[1::2])) for s in (first, second))
    both = sum(max(0, min(p[1], q[1]) - max(p[0], q[0])) for p in a for q in b)
    return length(a) + length(b) - 2 * both


def compare(triangles, official, window, bore=0, limit=0.05):
    """[largest difference on one ray, average difference per ray that hits the part], in mm.

    A ray that just touches a surface can hit one part and miss the other. So where a ray differs more than
    the limit, the smallest difference of the rays 0.005 and 0.02 mm to all sides counts as the largest difference."""
    ours = signature(triangles, window, bore)
    if [len(rows) for rows in ours] != [len(rows) for rows in official]:
        raise ValueError("the signatures have a different grid; measure the official models again")
    pairs = {(axis, i): difference(a, b) for axis, rows in enumerate(ours)
             for i, (a, b) in enumerate(zip(rows, official[axis])) if a or b}
    if not pairs:
        raise ValueError("no ray hits the part")
    average = sum(pairs.values()) / len(pairs)
    for shift in [(d * u, d * v) for d in (0.005, 0.02) for u, v in ((1, 0), (-1, 0), (0, 1), (0, -1))]:
        if max(pairs.values()) <= limit:
            break
        moved = signature(triangles, window, bore, shift=shift)
        for (axis, i), value in pairs.items():
            pairs[axis, i] = min(value, difference(moved[axis][i], official[axis][i]))
    return max(pairs.values()), average

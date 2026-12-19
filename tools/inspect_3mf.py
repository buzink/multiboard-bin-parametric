import argparse
import xml.etree.ElementTree as ET
import zipfile

parser = argparse.ArgumentParser(description="Show the plates, objects and thumbnails in a generated 3MF.")
parser.add_argument("archive_path", help="Path to a 3MF file, for example export/3mf/bin-opengrid_snap-d40-h20_small.3mf")
archive_path = parser.parse_args().archive_path

with zipfile.ZipFile(archive_path, 'r') as zip_ref:
    with zip_ref.open('Metadata/model_settings.config') as f:
        xml_content = f.read()
    
    png_files = sorted([f for f in zip_ref.namelist() if f.startswith('Metadata/plate_') and f.endswith('.png')])

root = ET.fromstring(xml_content)

# Map object_id to name
object_map = {}
for obj in root.findall('object'):
    obj_id = obj.attrib['id']
    name = "Unknown"
    for meta in obj.findall('metadata'):
        if meta.attrib.get('key') == 'name':
            name = meta.attrib['value']
            break
    object_map[obj_id] = name

# Extract plates
plates_info = []
for plate in root.findall('plate'):
    info = {}
    for meta in plate.findall('metadata'):
        key = meta.attrib.get('key')
        if key in ['plater_id', 'plater_name', 'thumbnail_file']:
            info[key] = meta.attrib['value']
    
    # Get object_ids from model_instance
    obj_ids = []
    for mi in plate.findall('model_instance'):
        for meta in mi.findall('metadata'):
            if meta.attrib.get('key') == 'object_id':
                obj_ids.append(meta.attrib['value'])
    info['object_ids'] = obj_ids
    plates_info.append(info)

# Order plates by plater_id numerically if possible, else lexical
try:
    plates_info.sort(key=lambda x: int(x.get('plater_id', 0)))
except ValueError:
    plates_info.sort(key=lambda x: x.get('plater_id', ''))

print(f"{'Plater ID':<10} | {'Plater Name':<20} | {'Thumbnail File':<25} | {'Objects (ID: Name)'}")
print("-" * 100)
for p in plates_info:
    objs_str = ", ".join([f"{oid}: {object_map.get(oid, 'Unknown')}" for oid in p['object_ids']])
    print(f"{p.get('plater_id', ''):<10} | {p.get('plater_name', ''):<20} | {p.get('thumbnail_file', ''):<25} | {objs_str}")

print("\nPlate PNG files in 3MF:")
for png in png_files:
    print(f"  {png}")

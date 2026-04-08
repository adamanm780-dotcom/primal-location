"""
Converts seed_locations.csv → lib/data/mock/mock_locations.dart
Run: python data/generate_mock.py
"""
import csv
import re

VALID_PRODUCTS = {
    'rohmilch', 'kaese', 'fleisch', 'wildfleisch', 'fisch', 'colostrum',
    'innereien', 'blut', 'knochen', 'bone_broth', 'eier', 'honig',
    'fermentiertes', 'gemuese', 'obst', 'brot', 'demeter',
}

VALID_CATEGORIES = {
    'bio_bauernhof', 'demeter_hof', 'hofladen', 'milchautomat', 'wildfleisch',
    'fischhof', 'bioladen', 'naturkostladen', 'wochen_markt', 'direkt_vermarkter',
    'kaeserei', 'imkerei', 'jagdhof',
}

VALID_TRUST = {
    'manuell_verifiziert', 'osm_enriched', 'osm_only', 'ugc_moderiert', 'ugc_unmoderiert',
}

def dart_str(s):
    """Escape a string for Dart single-quote."""
    if not s or s.strip() == '':
        return 'null'
    # escape backslash, then single quote, then dollar sign
    s = s.replace('\\', '\\\\').replace("'", "\\'").replace('$', r'\$')
    return f"'{s}'"

def dart_bool(s):
    return 'true' if str(s).strip().lower() == 'true' else 'false'

def products_dart(pipe_str):
    if not pipe_str or pipe_str.strip() == '':
        return '[]'
    tags = [t.strip() for t in pipe_str.split('|') if t.strip() in VALID_PRODUCTS]
    if not tags:
        return '[]'
    items = ', '.join(f'ProductTag.{t}' for t in tags)
    return f'[{items}]'

def tags_dart(pipe_str):
    if not pipe_str or pipe_str.strip() == '':
        return '[]'
    tags = [t.strip() for t in pipe_str.split('|') if t.strip()]
    if not tags:
        return '[]'
    items = ', '.join(dart_str(t) for t in tags)
    return f'[{items}]'

def category_dart(s):
    s = s.strip()
    if s not in VALID_CATEGORIES:
        return 'LocationCategory.hofladen'
    return f'LocationCategory.{s}'

def trust_dart(s):
    s = s.strip()
    if s not in VALID_TRUST:
        return 'TrustLevel.ugc_unmoderiert'
    return f'TrustLevel.{s}'

def nullable_str(s):
    s = s.strip() if s else ''
    if not s:
        return 'null'
    return dart_str(s)

rows = []
with open('data/seed_locations.csv', encoding='utf-8', newline='') as f:
    reader = csv.DictReader(f)
    for row in reader:
        rows.append(row)

print(f'Parsed {len(rows)} rows')

lines = []
lines.append("import 'package:latlong2/latlong.dart';")
lines.append('')
lines.append("import 'package:primal_location/data/models/location.dart';")
lines.append("import 'package:primal_location/data/models/product_category.dart';")
lines.append('')
lines.append('// AUTO-GENERATED from data/seed_locations.csv — do not edit manually.')
lines.append('// Run: python data/generate_mock.py')
lines.append(f'// {len(rows)} locations | DACH coverage')
lines.append('final mockLocations = <Location>[')

for row in rows:
    lat  = row['lat'].strip()
    lng  = row['lng'].strip()
    iid  = dart_str(row['id'].strip())
    name = dart_str(row['name'].strip())
    slug = dart_str(row['slug'].strip())
    cat  = category_dart(row['category'])
    addr = dart_str(row['address'].strip())
    country = dart_str(row['country'].strip())
    desc = nullable_str(row.get('short_description', ''))
    web  = nullable_str(row.get('website', ''))
    phone = nullable_str(row.get('phone', ''))
    prods = products_dart(row.get('products', ''))
    tags  = tags_dart(row.get('tags', ''))
    trust = trust_dart(row.get('trust_level', ''))
    is_bio     = dart_bool(row.get('is_bio', 'false'))
    is_dem     = dart_bool(row.get('is_demeter', 'false'))
    h_rohm     = dart_bool(row.get('hat_rohmilch', 'false'))
    h_wild     = dart_bool(row.get('hat_wildfleisch', 'false'))
    h_inn      = dart_bool(row.get('hat_innereien', 'false'))
    h_col      = dart_bool(row.get('hat_colostrum', 'false'))
    h_blut     = dart_bool(row.get('hat_blut', 'false'))
    h_fisch    = dart_bool(row.get('hat_fisch', 'false'))
    conf       = dart_str(row.get('confidence_level', 'medium').strip() or 'medium')
    origin     = nullable_str(row.get('data_origin', ''))
    evidence   = nullable_str(row.get('evidence_text', ''))
    inf_type   = nullable_str(row.get('inference_type', ''))
    hidden_gem = dart_bool(row.get('is_hidden_gem', 'false'))

    block = f"""  const Location(
    id: {iid},
    name: {name},
    slug: {slug},
    category: {cat},
    coordinates: LatLng({lat}, {lng}),
    address: {addr},
    country: {country},
    shortDescription: {desc},
    website: {web},
    phone: {phone},
    products: {prods},
    tags: {tags},
    trustLevel: {trust},
    isBio: {is_bio},
    isDemeter: {is_dem},
    hatRohmilch: {h_rohm},
    hatWildfleisch: {h_wild},
    hatInnereien: {h_inn},
    hatColostrum: {h_col},
    hatBlut: {h_blut},
    hatFisch: {h_fisch},
    confidenceLevel: {conf},
    dataOrigin: {origin},
    evidenceText: {evidence},
    inferenceType: {inf_type},
    isHiddenGem: {hidden_gem},
  ),"""
    lines.append(block)

lines.append('];')

output = '\n'.join(lines)
out_path = 'lib/data/mock/mock_locations.dart'
with open(out_path, 'w', encoding='utf-8') as f:
    f.write(output)

print(f'Written {len(rows)} locations to {out_path}')

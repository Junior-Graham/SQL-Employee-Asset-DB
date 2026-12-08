"""Run with Python 3 from any directory to reconcile the embedded snapshot."""
import base64, csv, json, sqlite3
from pathlib import Path
root = Path(__file__).resolve().parent
model = json.loads((root/'Start.SemanticModel/model.bim').read_text())
table = model['model']['tables'][0]
raw = table['partitions'][0]['source']['expression'][1].split('"')[1]
assert base64.b64decode(raw).decode().splitlines() == (root/'hires.csv').read_text().splitlines()
with (root/'hires.csv').open() as stream:
    header, *rows = csv.reader(stream)
assert len(rows) == len({row[0] for row in rows}) == 720
assert all(set(row[5:]) <= {'0','1'} and len(row)==8 for row in rows)
db = sqlite3.connect(':memory:')
db.execute('CREATE TABLE hires (' + ','.join(header) + ')')
db.executemany('INSERT INTO hires VALUES (?,?,?,?,?,?,?,?)',rows)
groups = db.execute((root/'check.sql').read_text()).fetchall()
assert groups == [('1-4 days',216,96,44.4,35,60,57),('5+ days',504,422,83.7,15,35,36)]
fields = {f['name'] for f in table['columns'] + table['measures']}
for path in root.rglob('visual.json'):
    query = json.loads(path.read_text())['visual']['query']['queryState']
    for role in query.values():
        for item in role['projections']:
            assert item['queryRef'].split('.')[1] in fields
print('Snapshot, unique IDs, task flags, SQL totals and report field references passed.')

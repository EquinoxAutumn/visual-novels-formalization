"""Usage: python verify.py [path/to/majokoi.zip]. No external packages required.
Check delivered schedules, anchors, traces and optional source against the archive.
"""
from pathlib import Path
import csv, hashlib, itertools, json, struct, sys, zipfile
from collections import defaultdict
if not __debug__:
    raise RuntimeError('Run without Python optimization flags.')
base=Path(__file__).resolve().parent
data=base/'data'
def table(name):
    with (data/(name+'.csv')).open(encoding='utf-8-sig',newline='') as f:
        return list(csv.DictReader(f))
records=table('records')
assert [int(r['json_id']) for r in records]==list(range(1,40204))
scenes=table('scenes')
assert len(set(s['scene'] for s in scenes))==183
assert all(r['first_step'] or r['replay_step'] or r['first_alternate_step'] for r in records)
assert len(table('knowledge'))==118 and len(table('chronology'))==64
assert all(0<int(x['earlier'])<int(x['later'])<=64 for x in table('dependencies'))
for k in table('knowledge'):
    a,b=int(k['first_json']),int(k['last_json'])
    assert a<=b and records[a-1]['scene']==records[b-1]['scene']==k['scene']
    assert k['first_step'] or k['replay_step']
paths=set()
for x in itertools.permutations('KLSF'):
    for y in itertools.permutations('RHM'):
        t=''.join(a+b for a,b in zip(x,y))+x[-1]+'PD'
        if t.index('R')<t.index('S') and t.index('H')<t.index('F'):
            paths.add(t)
assert len(paths)==28 and paths=={s['pattern'] for s in table('schedules')}
def walk(name,column):
    ids=[]
    for row in table(name):
        if not row['first_id']:continue
        for i in range(int(row['first_id']),int(row['last_id'])+1):
            assert row['scene']==records[i-1]['scene']
            assert records[i-1][column]==row['step']
            ids.append(i)
    assert len(ids)==len(set(ids))
    return ids
first=walk('first_trace','first_step')
again=walk('reread_trace','replay_step')
assert set(range(1,40204))-set(first)-set(again)==set(range(21353,21385))
assert [n for n in again if n in {39773,39793,39861,39917}]==[39793,39917,39861,39773]
for path in table('replay_paths'):
    m=int(path['starting_mask'])
    stop=''
    for row in table('recall'):
        bit=int(row['mask'])
        if bit & int(path['selected_bits']):
            m |= bit
            if m==15:
                stop=row['json_id']
                break
    assert path['completion_json']==stop
print('Indexes, 28 schedules, both reference traces and 256 hypothetical mask combinations passed.')
if len(sys.argv)<2:
    print('Source comparison skipped. Pass the original ZIP to perform it.')
    sys.exit(0)
with zipfile.ZipFile(sys.argv[1]) as archive:
    originals={}
    for name,digest in json.loads((data/'check.json').read_text())['sha256'].items():
        blob=archive.read('majokoi/'+name)
        assert hashlib.sha256(blob).hexdigest()==digest
        originals[name]=blob
script=json.loads(originals['script.json'])
code=originals['SCRIPT.SRC']
text=originals['TEXT.DAT']
labels=[None]+[12+v for (v,) in struct.iter_unpack('<i',originals['POINT.DAT'][16:])][::-1]
def word(pos):
    return struct.unpack_from('<I',code,pos)[0]
def txt(ptr):
    return text[ptr+4:text.index(0,ptr+4)].decode('cp932').replace('<br>','\r\n')
for r,obj in zip(records,script,strict=True):
    x=int(r['src_offset'],16)
    assert word(x)==0x10017
    opt=word(x+4)==0x60002
    m=word(x-4 if opt else x-20)
    assert struct.unpack_from('<I',text,m)[0]==int(r['text_id'])
    expected={'message':txt(m)}
    if not opt and word(x-12)!=0xfffffff:expected['name']=txt(word(x-12))
    assert expected==obj
for s in scenes:
    call=int(s['call_site'],16)
    assert word(call)==0x1000B
    if not s['scene'].startswith('X'):
        target=labels[word(call+4)]
        assert txt(word(target+40)).strip()==s['scene']
for r in table('echoes'):
    for d in range(int(r['length'])):
        assert script[int(r['first_json'])+d-1]['message']==script[int(r['second_json'])+d-1]['message']
for day,loc in enumerate([0x36b8,0x36e4,0x3744,0x3778,0x37d0,0x37fc,0x388c,0x38b8,0x3908]):
    assert word(loc)==0x1000B and labels[word(loc+4)]==0x40f0 and word(loc-12)==day
for r in table('recall'):
    x=int(r['handler_offset'],16)
    assert word(x+8)==int(r['mask']) and word(x+20)==241 and word(x+24)==0x10007
    assert word(x+80)==0x1000C and word(x+88)==15
for x in [0x46d0,0x4b38,0x4bf8]:
    assert word(x+4)==0x90017 and labels[word(x-4)]==0x3a38
print('Four source hashes, all 40,203 messages, scene calls, exact echoes, day calls and recall anchors passed.')

cat > tools/gen_offsets.py <<'EOF'
#!/usr/bin/env python3
"""Генерирует offsets/<version>.lua из dump.cs (Il2CppDumper).

    python3 tools/gen_offsets.py --dump dump.cs --version 0.30.0 --out offsets/0.30.0.lua
"""
import argparse, re, sys

FIELD_RE = re.compile(r'^\s*(?:public|private|protected|internal|static)[^;()]*\s(\w+);\s*//\s*0x([0-9A-Fa-f]+)')
CLASS_RE = re.compile(r'^\s*(?:public|internal)?\s*(?:sealed\s+)?class\s+(\w+)')

TARGET = {
    'Player':       {'playerTeam': ['team', 'm_Team'], 'playerBones': ['bones', 'm_Bones'],
                     'playerTransform': ['transform', 'm_Transform']},
    'Camera':       {'camFov': ['fieldOfView', 'm_FieldOfView']},
    'Transform':    {'trPosition': ['m_LocalPosition'], 'trRotation': ['m_LocalRotation']},
    'Match':        {'playerList': ['players', 'm_Players']},
    'List<Player>': {'listItems': ['_items'], 'listSize': ['_size']},
}

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--dump', required=True)
    ap.add_argument('--version', required=True)
    ap.add_argument('--out', required=True)
    a = ap.parse_args()

    found, cur = {}, None
    with open(a.dump, encoding='utf-8', errors='replace') as f:
        for line in f:
            m = CLASS_RE.match(line)
            if m:
                cur = m.group(1)
                continue
            if cur not in TARGET:
                continue
            m = FIELD_RE.match(line)
            if not m:
                continue
            name, off = m.group(1), int(m.group(2), 16)
            for key, aliases in TARGET[cur].items():
                if name in aliases:
                    found.setdefault(key, off)

    missing = [k for c in TARGET.values() for k in c if k not in found]
    if missing:
        print('не найдено: ' + ', '.join(missing), file=sys.stderr)

    with open(a.out, 'w') as f:
        f.write('-- автогенерация для версии %s\n' % a.version)
        f.write('return {\n')
        for k, v in sorted(found.items()):
            f.write('    %s = 0x%X,\n' % (k, v))
        f.write('    -- заполняется вручную:\n')
        f.write('    -- playerList, localPlayer, cameraObj, camTransform, myTeam\n')
        f.write('}\n')
    print('%s: %d/%d' % (a.out, len(found), sum(len(v) for v in TARGET.values())))

if __name__ == '__main__':
    main()
EOF
chmod +x tools/gen_offsets.py

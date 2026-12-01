cat > build/build.py <<'EOF'
#!/usr/bin/env python3
"""Склеивает src/* в один build/esp.lua."""
import pathlib, re

ROOT = pathlib.Path(__file__).resolve().parent.parent
ORDER = ['config', 'mem', 'w2s', 'esp', 'overlay', 'ui']
REQ = re.compile(r"local\s+(\w+)\s*=\s*require\('([\w.]+)'\)")

parts = ['-- so2-esp-gg build\n__mods = {}\n']
for name in ORDER:
    body = (ROOT / 'src' / (name + '.lua')).read_text()
    body = REQ.sub(lambda m: 'local %s = __mods["%s"]' % (m.group(1), m.group(2)), body)
    if body.lstrip().startswith('return'):
        body = body.replace('return ', '__mods["%s"] = ' % name, 1)
    parts.append('\n-- ==== %s ====\n%s\n' % (name, body))

(ROOT / 'build').mkdir(exist_ok=True)
(ROOT / 'build' / 'esp.lua').write_text(''.join(parts))
print('ok: build/esp.lua')
EOF
chmod +x build/build.py

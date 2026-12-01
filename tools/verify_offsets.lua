cat > tools/verify_offsets.lua <<'EOF'
-- Запускать в GG с аттачем к игре. Проверяет, что оффсеты не пустые и не битые.
local o   = require('mem')
local off = require('offsets.active')
local bad = 0

local function check(name, addr)
    if addr == 0 then
        print(('%-16s ПУСТО'):format(name)); bad = bad + 1; return
    end
    local v = o.ptr(addr)
    print(('%-16s 0x%X -> 0x%X'):format(name, addr, v))
    if v == 0 then bad = bad + 1 end
end

check('playerList', o.ptr(off.playerList))
check('localPlayer', o.ptr(off.localPlayer))
check('cameraObj',  o.ptr(off.cameraObj))
print(('проблем: %d'):format(bad))
EOF

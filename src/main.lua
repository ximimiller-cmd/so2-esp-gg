cat > src/main.lua <<'EOF'
local cfg     = require('config')
local o       = require('mem')
local w2s     = require('w2s')
local esp     = require('esp')
local overlay = require('overlay')
local ui      = require('ui')
local off     = require('offsets.active')

if gg.getTargetPackage() ~= 'com.axlebolt.standoff2' then
    gg.alert('Запусти скрипт с аттачем к Standoff 2'); return
end

if not off then gg.alert('Нет оффсетов под эту версию — см. docs/dumping.md'); return end

local info = gg.getTargetInfo()
local SW, SH = info.screenWidth, info.screenHeight
w2s.init(SW, SH)

local ov = overlay.create(SW, SH)
gg.setVisible(false)

local cam = nil

while true do
    overlay.clear(ov)
    cam = w2s.readCamera(o, off)

    if cam then
        local list = o.ptr(off.playerList)
        local n    = o.i32(off.playerList + off.listSize)
        if list ~= 0 then
            local me = o.ptr(off.localPlayer)
            for _, pl in ipairs(esp.collect(o, off, list, n, me, cfg)) do
                local d = w2s.dist(pl.pos, cam.pos)
                if d <= cfg.maxDist then
                    local hx, hy = w2s.project(cam, pl.pos)
                    if hx then
                        if cfg.boxes then
                            local w = math.max(24, 600 / d)
                            local h = w * 1.9
                            ov.paint:setColor(cfg.colorBox)
                            ov.canvas:drawRect(hx - w/2, hy - h, hx + w/2, hy, ov.paint)
                        end
                        if cfg.skeleton then
                            local pts = esp.bones(o, off, pl)
                            if pts then
                                ov.paint:setColor(cfg.colorSkel)
                                for _, link in ipairs(cfg.boneLinks) do
                                    local a, b = pts[link[1]], pts[link[2]]
                                    if a and b then
                                        local ax, ay = w2s.project(cam, a)
                                        local bx, by = w2s.project(cam, b)
                                        if ax and bx then
                                            ov.canvas:drawLine(ax, ay, bx, by, ov.paint)
                                        end
                                    end
                                end
                            end
                        end
                        if cfg.distance then
                            ov.paint:setColor(cfg.colorText)
                            ov.canvas:drawText(('%dm'):format(math.floor(d)), hx - 16, hy - 8, ov.paint)
                        end
                    end
                end
            end
        end
    end

    overlay.flush(ov)
    gg.sleep(cfg.frameDelay)
end
EOF

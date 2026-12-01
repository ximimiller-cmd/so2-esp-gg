cat > src/esp.lua <<'EOF'
local M = {}

function M.origin(o, off, pl)
    local tr = o.ptr(pl + off.playerTransform)
    if tr == 0 then return nil end
    return o.vec3(tr + off.trPosition)
end

function M.collect(o, off, list, count, me, cfg)
    local out = {}
    local n = math.min(count, cfg.maxPlayers)
    for i = 0, n - 1 do
        local pl = o.ptr(list + off.listItems + i * 0x8)
        if pl ~= 0 and pl ~= me then
            local team = o.i32(pl + off.playerTeam)
            if cfg.showTeammates or team ~= cfg.myTeam then
                local pos = M.origin(o, off, pl)
                if pos then out[#out + 1] = {obj = pl, pos = pos} end
            end
        end
    end
    return out
end

function M.bones(o, off, pl)
    local arr = o.ptr(pl + off.playerBones)
    if arr == 0 then return nil end
    local pts = {}
    for name, idx in pairs(off.boneIndex) do
        local tr = o.ptr(arr + 0x20 + idx * 0x8)
        if tr ~= 0 then pts[name] = o.vec3(tr + off.trPosition) end
    end
    return pts
end

return M
EOF

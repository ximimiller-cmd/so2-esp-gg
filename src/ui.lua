cat > src/ui.lua <<'EOF'
local M = {}
M.cfg = {
    boxes = true, skeleton = true, distance = true,
    showTeammates = false, maxPlayers = 16, maxDist = 120,
}

function M.menu()
    while true do
        local items = {
            ('Боксы: %s'):format(M.cfg.boxes and 'вкл' or 'выкл'),
            ('Скелет: %s'):format(M.cfg.skeleton and 'вкл' or 'выкл'),
            ('Дистанция: %s'):format(M.cfg.distance and 'вкл' or 'выкл'),
            ('Свои: %s'):format(M.cfg.showTeammates and 'вкл' or 'выкл'),
            'Дальность: ' .. M.cfg.maxDist,
            'Старт',
        }
        local c = gg.choice(items, nil, 'SO2 ESP')
        if not c then return false end
        if c == 1 then M.cfg.boxes = not M.cfg.boxes
        elseif c == 2 then M.cfg.skeleton = not M.cfg.skeleton
        elseif c == 3 then M.cfg.distance = not M.cfg.distance
        elseif c == 4 then M.cfg.showTeammates = not M.cfg.showTeammates
        elseif c == 5 then
            local r = gg.prompt({'Макс. дистанция'}, {tostring(M.cfg.maxDist)}, {'number'})
            if r then M.cfg.maxDist = tonumber(r[1]) end
        elseif c == 6 then return true end
    end
end

return M
EOF

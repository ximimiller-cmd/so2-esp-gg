cat > src/mem.lua <<'EOF'
local M = {}

function M.baseOf(name)
    for _, r in ipairs(gg.getRangesList(name)) do
        if r.state:find('X') then return r.start end
    end
    return 0
end

function M.ptr(a)
    if a == 0 then return 0 end
    local v = gg.getValues({{address = a, flags = gg.TYPE_QWORD}})[1]
    if not v or v.value == 0 or v.value == -1 then return 0 end
    return v.value
end

function M.i32(a)
    local v = gg.getValues({{address = a, flags = gg.TYPE_DWORD}})[1]
    return v and v.value or 0
end

function M.f32(a)
    local v = gg.getValues({{address = a, flags = gg.TYPE_FLOAT}})[1]
    return v and v.value or 0
end

function M.vec3(a) return {M.f32(a), M.f32(a + 4), M.f32(a + 8)} end
function M.quat(a) return {M.f32(a), M.f32(a + 4), M.f32(a + 8), M.f32(a + 12)} end

function M.chain(obj, ...)
    local cur = obj
    for _, off in ipairs({...}) do
        if cur == 0 then return 0 end
        cur = M.ptr(cur + off)
    end
    return cur
end

return M
EOF

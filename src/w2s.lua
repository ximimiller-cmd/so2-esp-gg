cat > src/w2s.lua <<'EOF'
local M = {}
local SW, SH = 0, 0

function M.init(w, h) SW, SH = w, h end

function M.readCamera(o, off)
    local cam = o.ptr(off.cameraObj)
    if cam == 0 then return nil end
    local tr = o.ptr(cam + off.camTransform)
    if tr == 0 then return nil end
    return {
        pos = o.vec3(tr + off.trPosition),
        rot = o.quat(tr + off.trRotation),
        fov = o.f32(cam + off.camFov),
    }
end

function M.project(cam, p)
    local qx, qy, qz, qw = cam.rot[1], cam.rot[2], cam.rot[3], cam.rot[4]
    local dx, dy, dz = p[1] - cam.pos[1], p[2] - cam.pos[2], p[3] - cam.pos[3]

    local vx = (1 - 2*(qy*qy + qz*qz))*dx + 2*(qx*qy + qz*qw)*dy + 2*(qx*qz - qy*qw)*dz
    local vy = 2*(qx*qy - qz*qw)*dx + (1 - 2*(qx*qx + qz*qz))*dy + 2*(qy*qz + qx*qw)*dz
    local vz = 2*(qx*qz + qy*qw)*dx + 2*(qy*qz - qx*qw)*dy + (1 - 2*(qx*qx + qy*qy))*dz

    if vz > -0.05 then return nil end

    local d = math.tan(math.rad(cam.fov * 0.5))
    local nx = vx / (-vz * d * (SW / SH))
    local ny = vy / (-vz * d)
    return (nx * 0.5 + 0.5) * SW, (1 - (ny * 0.5 + 0.5)) * SH
end

function M.dist(a, b)
    local dx, dy, dz = a[1]-b[1], a[2]-b[2], a[3]-b[3]
    return math.sqrt(dx*dx + dy*dy + dz*dz)
end

return M
EOF

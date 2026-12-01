cat > src/overlay.lua <<'EOF'
local M = {}

function M.create(w, h)
    local ctx = luajava.newInstance('android.app.ActivityThread'):currentApplication()
    local wm  = ctx:getSystemService('window')

    local cfg = luajava.newInstance('android.graphics.Bitmap$Config')
    local bmp = luajava.newInstance('android.graphics.Bitmap'):createBitmap(w, h, cfg.ARGB_8888)

    local iv = luajava.newInstance('android.widget.ImageView', ctx)
    iv:setImageBitmap(bmp)
    iv:setBackgroundColor(0)

    local lp = luajava.newInstance('android.view.WindowManager$LayoutParams',
        w, h, 0, 0, 2, 0x400 | 0x200 | 0x10)
    wm:addView(iv, lp)

    local canvas = luajava.newInstance('android.graphics.Canvas', bmp)
    local paint  = luajava.newInstance('android.graphics.Paint')
    paint:setStrokeWidth(2)
    paint:setStyle(1)
    paint:setAntiAlias(true)
    paint:setTextSize(28)

    return {iv = iv, bmp = bmp, canvas = canvas, paint = paint, wm = wm}
end

function M.clear(o) o.bmp:eraseColor(0) end
function M.flush(o) o.iv:invalidate() end

function M.destroy(o)
    pcall(function() o.wm:removeView(o.iv) end)
end

return M
EOF

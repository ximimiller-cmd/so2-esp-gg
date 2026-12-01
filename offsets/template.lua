cat > offsets/template.lua <<'EOF'
-- Шаблон. Копируй в offsets/<версия>.lua и заполняй после дампа.
return {
    -- цепочки объектов
    playerList      = 0x0,   -- адрес статического List<Player>
    localPlayer     = 0x0,   -- адрес указателя на своего игрока
    cameraObj        = 0x0,  -- адрес статики Camera.main
    camTransform     = 0x8,  -- Camera -> Transform (обычно фикс)

    -- List<T>
    listItems = 0x10,
    listSize  = 0x18,

    -- Player
    playerTeam      = 0x0,
    playerBones     = 0x0,
    playerTransform = 0x0,

    -- Transform
    trPosition = 0x38,
    trRotation = 0x44,

    -- Camera
    camFov = 0x0,

    -- своя команда
    myTeam = 0,

    -- индексы костей (заполняется по риг-хуманоиду)
    boneIndex = {
        head = 0, neck = 1, pelvis = 2,
        lknee = 3, rknee = 4, lfoot = 5, rfoot = 6,
        lhand = 7, rhand = 8,
    },
}
EOF

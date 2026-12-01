cat > src/config.lua <<'EOF'
return {
    colorBox   = 0xFF2F80FF,
    colorSkel  = 0xFF00B4FF,
    colorText  = 0xFFFFFFFF,
    maxPlayers = 16,
    maxDist    = 120,
    frameDelay = 70,
    boneLinks  = {
        {'head','neck'}, {'neck','pelvis'},
        {'pelvis','lknee'}, {'lknee','lfoot'},
        {'pelvis','rknee'}, {'rknee','rfoot'},
        {'neck','lhand'}, {'neck','rhand'},
    },
}
EOF

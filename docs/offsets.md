cat > docs/offsets.md <<'EOF'
# Соглашение по оффсетам

| Ключ | Что это | Как искать |
|---|---|---|
| playerList | статический `List<Player>` | xref на `Match.players` в dump.cs |
| localPlayer | указатель на своего игрока | поле `localPlayer` в `Match`/`Game` |
| cameraObj | объект главной камеры | статик `Camera.main` кэш или xref `get_main` |
| camTransform | `Camera -> Transform` | фиксировано 0x8 (m_CachedPtr) |
| myTeam | своя команда | читается из localPlayer+playerTeam |
| boneIndex | таблица имя->индекс кости | по порядку в `Player.bones` |

Все оффсеты — только hex. Каждый файл в `offsets/` соответствует одной версии игры и не переиспользуется.
EOF

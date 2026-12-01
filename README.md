cat > README.md <<'EOF'
# so2-esp-gg

ESP для Standoff 2 через GameGuardian: боксы, скелет, дистанция.

- **Требуется:** root (temp root тоже ок), GameGuardian 101+, luajava
- **Платформа:** Android, ARM64, Unity IL2CPP
- **Статус:** учебный проект, оффсеты привязаны к версии игры

## Установка

1. Собери один файл: `python3 build/build.py`
2. Закинь `build/esp.lua` в `/sdcard/`
3. Запусти SO2, сверни, открой GG, приаттачься к `com.axlebolt.standoff2`
4. Выполни скрипт, вернись в игру

## Обновление под новую версию игры

```bash
python3 tools/gen_offsets.py --dump dump.cs --version 0.30.0 --out offsets/0.30.0.lua

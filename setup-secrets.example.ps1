# Секреты для MCP-серверов omemo-marketing — ШАБЛОН.
#
# .mcp.json ссылается на переменные окружения через ${VAR} — сами ключи
# в репозитории нигде не хранятся. Этот файл — шаблон с плейсхолдерами,
# коммитится в git. Реальные значения сюда не вписывать.
#
# Как использовать:
#   1. Скопируй этот файл в setup-secrets.ps1 (это имя в .gitignore —
#      git его никогда не увидит, даже если внутри будут реальные ключи):
#        Copy-Item setup-secrets.example.ps1 setup-secrets.ps1
#   2. В setup-secrets.ps1 впиши реальные значения вместо "ВСТАВЬ_КЛЮЧ_СЮДА".
#   3. Запусти файл один раз:  powershell -ExecutionPolicy Bypass -File .\setup-secrets.ps1
#   4. Полностью перезапусти терминал/Claude Code — setx применяется только
#      к новым процессам, текущая сессия переменную не увидит.
#   5. Если добавляешь новый ключ сюда (в шаблон) — добавь его и в
#      setup-secrets.ps1 у себя локально, шаблон не синхронизируется сам.

# ElevenLabs (озвучка) — .mcp.json -> mcpServers.elevenlabs
# Ключ: elevenlabs.io -> Settings -> API Keys
setx ELEVENLABS_API_KEY "ВСТАВЬ_КЛЮЧ_СЮДА"

# Nano Banana / Gemini (генерация кадров) — .mcp.json -> mcpServers.nanobanana
# Ключ: Google AI Studio -> makersuite.google.com/app/apikey
setx GEMINI_API_KEY "ВСТАВЬ_КЛЮЧ_СЮДА"

# Kling AI (анимация кадров в видео) — .mcp.json -> mcpServers.mcp-kling
# Ключи (два): app.klingai.com/global/dev/api-key -> "+ Create a new API Key"
setx KLING_ACCESS_KEY "ВСТАВЬ_КЛЮЧ_СЮДА"
setx KLING_SECRET_KEY "ВСТАВЬ_КЛЮЧ_СЮДА"

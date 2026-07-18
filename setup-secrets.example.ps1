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

# Kling AI (анимация кадров в видео) — .mcp.json -> mcpServers.kling-mcp
# ОДИН ключ (новый формат API Key): app.klingai.com/global/dev/api-key -> "+ New API Key".
# Используется напрямую как Bearer (обёртка kling-mcp, не legacy AK/SK пара).
setx KLING_API_KEY "ВСТАВЬ_КЛЮЧ_СЮДА"

# Apify (тренды TikTok/Instagram для SMM) — .mcp.json -> mcpServers.apify
# ОДИН токен: console.apify.com -> Settings -> Integrations -> Personal API token.
# ВАЖНО: ключ вписывать ТОЛЬКО сюда (этот файл в .gitignore), а НЕ в .mcp.json.
setx APIFY_TOKEN "ВСТАВЬ_КЛЮЧ_СЮДА"

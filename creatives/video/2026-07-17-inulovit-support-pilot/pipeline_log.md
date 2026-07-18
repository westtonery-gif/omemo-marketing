# Inulovit support pilot — pipeline log

Дата: 2026-07-17

## Статус

Частично выполнено.

- Промпты Nano Banana / Kling / ElevenLabs подготовлены: `prompts.md`.
- Nano Banana keyframes сгенерированы: 3/3.
- Kling image2video: не запущен — дальнейший внешний API-вызов был заблокирован лимитом Codex/сессии.
- ElevenLabs VO: не запущен по той же причине; промпт и параметры готовы в `prompts.md`.

## Готовые кадры Nano Banana

- `nanobanana/scene-01-support-arrives.png`
- `nanobanana/scene-02-three-zones.png`
- `nanobanana/scene-03-calm-system.png`

## Что уже проверено

- Nano Banana MCP запускается при `IMAGE_OUTPUT_DIR`, направленном внутрь проекта.
- Дефолтная папка Nano Banana `C:\Users\zorig\nanobanana-images` недоступна в этой сессии, поэтому вывод перенаправлен в:
  `creatives/video/2026-07-17-inulovit-support-pilot/nanobanana/`
- `thinking_level=low` не поддерживается выбранной моделью NB2; успешный вызов сделан без `thinking_level`.
- Визуальные кадры сгенерированы без русского текста, логотипов и продуктовой банки.

## Готовые следующие вызовы

### Kling

Использовать `generate_video` в режиме `image2video`:

- `image_url`: base64 соответствующего PNG-кадра
- `duration`: `5`
- `mode`: `std`
- `model_name`: `kling-v1`
- промпты для каждой сцены — в `prompts.md`

### ElevenLabs

Использовать `text_to_speech`:

- `language`: `ru`
- `model_id`: `eleven_multilingual_v2`
- `stability`: `0.62`
- `similarity_boost`: `0.75`
- `style`: `0.18`
- `use_speaker_boost`: `true`
- `speed`: `0.94`
- `output_format`: `mp3_44100_128`
- текст VO — в `prompts.md`

## Compliance notes

- Финал сформулирован через «поддержку обменных процессов», а не через лечение, снижение сахара или гарантированный результат.
- В финальном VO добавлен дисклеймер: «Инуловит — БАД, не является лекарственным средством».

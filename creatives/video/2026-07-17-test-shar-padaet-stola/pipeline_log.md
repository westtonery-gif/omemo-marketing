# AI Creator smoke test — ball falls from table

Дата: 2026-07-17

## Цель теста

Проверить минимальный видео-пайплайн AI Creator через Kling MCP после настройки ключей.

## Сценарий

Простой тестовый ролик: матовый красный шар лежит на краю деревянного стола, катится вперёд, падает со стола вниз под действием гравитации.

## Использованный инструмент

- Шаг: видео-генерация
- Инструмент: `kling-mcp`
- MCP tool: `generate_video`
- Режим: `text2video`
- Авторизация: новый формат Kling — один `KLING_API_KEY` как Bearer key, без старой пары access/secret.
- Task ID: `906997548392120375`
- Kind: `text2video`
- Status: `succeed`

## Параметры

- `duration`: `5`
- `aspect_ratio`: `16:9`
- `mode`: `std`
- `model_name`: `kling-v1`

## Prompt

```text
A simple matte red ball on the edge of a plain wooden table. The ball rolls forward, drops off the table edge, and falls downward with natural gravity. Simple studio background, realistic physics, no text, no logos, no people.
```

## Negative prompt

```text
text, logo, watermark, people, hands, extra objects, unrealistic physics
```

## Output

- Local video: `creatives/video/2026-07-17-test-shar-padaet-stola/kling-ball-fall.mp4`

## Notes

- Nano Banana / image generation was intentionally skipped for this smoke test to isolate the Kling API path.
- First sandboxed call failed with `fetch failed`; the same MCP call succeeded after allowing external network access.
- The previous old Kling access/secret flow was not used.

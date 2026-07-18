# Инуловит — «Сахар это система» — полный ролик (промты для всех сервисов)

Дата: 2026-07-17
Формат: вертикальный/горизонтальный ролик, educational 3D cartoon. Длительность ~40 с (8 сцен × 5 с).
Slug: `2026-07-17-inulovit-sistema-reel`

## Задача

Полный ролик по референсу-раскадровке (тело, когда сахар часто скачет), но с **другой концовкой**:
не статичный показ продукта, а «решение боли» — компоненты Инуловита приходят командой поддержки
и система успокаивается. Тестирует все три сервиса: Nano Banana (кадры), Kling (анимация), ElevenLabs (озвучка).

Структура: **Акт 1 — проблема (5 сцен, по рефу)** → **Акт 2 — решение (3 сцены, кадры уже готовы у Codex)**.

## Compliance-рамка (обязательно, из `_context/04_restrictions.md`)

- Продукт — **БАД**, не лекарство. Только «поддержка обменных процессов», никаких «лечит», «снижает сахар», «результат к сроку».
- Продукт появляется **после** объяснения ситуации, не в лоб. Не «волшебная таблетка» — ценность в системе из трёх компонентов.
- Никакого страха как двигателя: тон эмпатичный, объясняющий. Симптомы показываем мягко, без стыда и запугивания.
- Обязательный дисклеймер в финале: «Инуловит — БАД, не является лекарственным средством».
- ⚠ **Флаг тимлиду**: формулировка «когда сахар часто скачет» взята из рефа. Она на грани с сайтом (который спорит с внутренним compliance — см. «Конфликт формулировок» в `_context/02_products.md`). Для публикации подтвердить у тимлида; VO ниже говорит про **энергию/обмен**, а не про снижение сахара продуктом.
- Весь текст в кадре (заголовки, дисклеймер) — **накладывается на монтаже**, в самих кадрах Nano Banana текста НЕТ (чтобы не было кривых AI-букв).

## Character bible (для консистентности между кадрами)

Одни и те же персонажи во всех сценах:
- **Мозг** — розовый морщинистый мозг с ножками, большие глаза.
- **Поджелудочная** — маленький вытянутый персиковый персонаж.
- **Печень** — красно-коричневый персонаж печени.
- **Сосуды/сердце** — красный светящийся сосудистый путь / маленький красный сердечко-персонаж.
- **Клетки** — круглые персиковые персонажи, держат тёплые «огоньки энергии».
- **Микрофлора** — крошечные разноцветные дружелюбные микробы в уютной деревне.
- **Помощники-компоненты**: **инулин** — зелёный росток/волокна (из корня одуванчика); **куркумин** — золотой корень куркумы; **дигидрокверцетин** — янтарный «флавоноид сибирской лиственницы».
- Мир — тёплый янтарный тоннель «внутри организма», светящиеся частицы, ретро-консоль без читаемого текста.

**Консистентность кадров:** при генерации кадров Акта 1 передавать в Nano Banana как reference image один из готовых кадров решения (`../2026-07-17-inulovit-support-pilot/nanobanana/scene-03-calm-system.png` — там есть мозг, поджелудочная, печень, сердце, клетки, микрофлора), чтобы дизайн персонажей совпал. Если параметр reference-изображения не поддержан выбранной моделью — держать единый словесный character bible выше.

## Global Nano Banana style prompt (для каждого кадра)

```text
Cinematic 3D animated educational health cartoon, warm amber and soft copper lighting, friendly expressive organ and nutrient characters inside a stylized inner body world, rounded soft shapes, shallow depth of field, glowing particles, organic tunnel background, premium but approachable health education look, emotional faces, soft volumetric fog, Pixar-like quality without copying any specific franchise, no horror, no medical clinic, no charts, no before-after, no product bottle, no text, no letters, no logos, no watermark.
```

## Global negative prompt

```text
text, letters, captions, logos, watermark, product bottle, medicine bottle, pills as medicine, doctor, hospital, syringe, scary medical imagery, blood, disease, before and after, glucose monitor, clinical proof stamp, fake testimonial, sales banner, price, discount, photorealistic gore, flat lay, laptop, desk, notebook, unreadable typography
```

---

# АКТ 1 — ПРОБЛЕМА (кадры нужно сгенерировать)

## Сцена P1 — Тело как система

- **Overlay-заголовок:** `ТВОЁ ТЕЛО, КОГДА САХАР ЧАСТО СКАЧЕТ`
- **VO:** `Когда энергия скачет, это чувствует не один орган — а вся система.`

**Nano Banana:**
```text
Create a 16:9 keyframe in the global cinematic 3D educational health cartoon style. A friendly group of organ characters stands together in the warm glowing inner-body tunnel, looking slightly uneasy and tired: a pink wrinkled brain character with little legs, a small elongated peach pancreas character, a reddish-brown liver character, and a small red heart/vessel character. Behind them a soft retro control console glows faintly with abstract lights. Mood: gentle worry, the moment before understanding, not scary. No text, no letters, no labels, no logos, no product bottle.
```
**Kling (image2video, 5s):**
```text
Animate this keyframe gently for 5 seconds. The organ characters shift and glance at each other with soft worried expressions, subtle breathing motion. Warm particles drift through the inner-body world. Slow cinematic push-in. Keep the same characters and composition. No text, no logos, no product bottle.
```

## Сцена P2 — Мозг: туман и тяга к сладкому

- **Overlay-заголовок:** `МОЗГ: ТУМАН. ТЯГА К СЛАДКОМУ. ЭТО НЕ ЛЕНЬ`
- **VO:** `Мозг первым ловит нестабильность: туман, раздражительность, тяга к быстрому сахару. Это не лень.`

**Nano Banana:**
```text
Create a 16:9 keyframe in the global style. The pink wrinkled brain character (same design) stands in soft drifting fog, looking foggy and a little irritated, reaching with one hand toward a glowing wrapped candy floating in warm light. Same warm inner-body world. Mood: relatable mental fog and craving, empathetic, not shameful, not scary. No text, no letters, no labels, no logos.
```
**Kling (image2video, 5s):**
```text
Animate for 5 seconds. Soft fog drifts around the brain character, it slowly reaches toward the floating glowing candy, eyes tired. Gentle glow pulse on the candy. Slow subtle camera drift. Keep same character and composition. No text, no logos.
```

## Сцена P3 — Поджелудочная: сигналов слишком много

- **Overlay-заголовок:** `ПОДЖЕЛУДОЧНАЯ: СИГНАЛОВ СЛИШКОМ МНОГО`
- **VO:** `Поджелудочной приходится работать активнее — сигналов после еды слишком много.`

**Nano Banana:**
```text
Create a 16:9 keyframe in the global style. The small elongated peach pancreas character (same design) stands at a glowing retro control console with many warm signal lights blinking at once (NO readable text, only abstract glowing buttons and lights). The pancreas looks overwhelmed but determined, pressing buttons with both hands. Same warm inner-body world. Mood: overworked, too many signals, gentle not alarming. No text, no letters, no labels, no logos.
```
**Kling (image2video, 5s):**
```text
Animate for 5 seconds. Many console lights blink rapidly and warmly, the pancreas character presses buttons hurriedly, small motion of effort. Soft particles. Slight camera push-in on the console. Keep same character and composition. No text, no logos.
```

## Сцена P4 — Клеткам нужна ровная энергия

- **Overlay-заголовок:** `КЛЕТКАМ НУЖНА РОВНАЯ ЭНЕРГИЯ`
- **VO:** `Клетки не просят конфету — они просят ровную, стабильную энергию. Печень видит перегрузку.`

**Nano Banana:**
```text
Create a 16:9 keyframe in the global style. A group of round peachy cell characters (same design) hold small energy lights of uneven brightness — some dim, some flickering — looking like they want steady calm energy. A reddish-brown liver character watches from slightly behind with a concerned but caring expression. Same warm inner-body world. Mood: cells asking for steady energy, gentle. No text, no letters, no labels, no logos.
```
**Kling (image2video, 5s):**
```text
Animate for 5 seconds. The cells' energy lights flicker unevenly, some dimming and brightening out of rhythm, cells look hopeful. The liver character sighs softly in the background. Warm particles drift. Slow camera. Keep same characters and composition. No text, no logos.
```

## Сцена P5 — Сосуды и микрофлора: тоже часть обмена

- **Overlay-заголовок:** `СОСУДЫ И МИКРОФЛОРА — ТОЖЕ ЧАСТЬ СИСТЕМЫ`
- **VO:** `Через сосуды всё доезжает до клеток. А микрофлора — тоже часть обмена. Сахар — это не один показатель. Это система.`

**Nano Banana:**
```text
Create a 16:9 keyframe in the global style. One connected scene: on one side a glowing red-orange vessel pathway winding through the warm inner-body world like roads; on the other side a cozy microbiota village with tiny colorful friendly microbe characters. Both shown as parts of one living system, softly linked by warm light. Same style and world. Mood: everything is connected, systemic, calm curiosity. No text, no letters, no labels, no logos, no arrows.
```
**Kling (image2video, 5s):**
```text
Animate for 5 seconds. Warm light flows gently along the vessel pathway, the microbe characters in the village move and wave calmly. Soft particles connect the two zones. Slow cinematic pan linking vessels and village. Keep same composition. No text, no logos, no arrows.
```

---

# АКТ 2 — РЕШЕНИЕ (кадры УЖЕ готовы — переиспользовать, не генерировать заново)

Кадры лежат в соседнем пилоте — брать их как вход для Kling (экономия лимита):
`../2026-07-17-inulovit-support-pilot/nanobanana/`

## Сцена S1 — Поддержка приходит командой

- **Готовый кадр:** `scene-01-support-arrives.png`
- **Overlay-заголовок:** `ПОДДЕРЖКА ПРИХОДИТ КОМАНДОЙ`
- **VO:** `Когда системе тяжело, ей нужна не волшебная кнопка, а поддержка сразу с нескольких сторон.`

**Kling (image2video, 5s):**
```text
Animate this keyframe gently for 5 seconds. The three nutrient-helper characters walk forward slowly with warm glowing support lights. The tired organ characters subtly brighten and look relieved. Soft particles drift through the inner body world. Camera makes a slow cinematic push-in. Keep the same characters, same composition, no text, no logos, no medical tools, no product bottle.
```

## Сцена S2 — Три зоны поддержки

- **Готовый кадр:** `scene-02-three-zones.png`
- **Overlay-заголовок:** `МИКРОФЛОРА. КЛЕТКИ. СОСУДЫ.`
- **VO:** `Инулин поддерживает микрофлору. Куркумин помогает системе справляться с нагрузкой. Дигидрокверцетин поддерживает сосуды и антиоксидантную защиту.`

**Kling (image2video, 5s):**
```text
Animate this keyframe for 5 seconds. Soft green, gold, and amber streams move gently from the three helper characters toward microbiota, cells, and vessel pathway. Microbe characters wave calmly, cells hold steady energy lights, vessel pathway glows softly. Keep motion slow, supportive, educational. No sudden cure effect, no text, no labels, no arrows, no logos.
```

## Сцена S3 — Система становится спокойнее (финал)

- **Готовый кадр:** `scene-03-calm-system.png`
- **Overlay-заголовок:** `ИНУЛОВИТ — ПОДДЕРЖКА ОБМЕННЫХ ПРОЦЕССОВ`
- **Overlay-дисклеймер (мелко):** `БАД. Не является лекарственным средством.`
- **VO:** `Инуловит помогает встроить поддержку обменных процессов в комплексный подход — вместе с питанием, привычками и вниманием к себе. Инуловит — БАД, не является лекарственным средством.`

**Kling (image2video, 5s):**
```text
Animate this final keyframe for 5 seconds. The fog around the brain gently clears a little, the signal console lights become less chaotic, cells breathe calmly with steady warm energy lights, vessel pathway glows evenly, microbiota village moves softly in the background. The three nutrient-helper characters stand with the group, calm and supportive. Camera slowly pulls back to reveal the coordinated system. No text, no labels, no product bottle, no miracle cure effect.
```

---

# ElevenLabs — озвучка-ДИАЛОГ (финальная версия, органы от первого лица)

Каждый орган говорит своим голосом. Файлы — `voiceover/dialog/<key>/…mp3` (по одному на реплику).

| # | Сцена | Голос (voice_id) | Реплика |
|---|---|---|---|
| p1 | P1 | Рассказчик River `SAz9YHcvj6GT2YYXdXww` | Когда энергия скачет, это чувствует не один орган — а вся система. |
| p2 | P2 | Мозг Roger `CwhRBWXzGAHq8TQ4Fs17` | Я, мозг, первым ловлю нестабильность. Туман, раздражительность… и тянет на сладкое. Это не лень — просто мне не хватает ровной энергии. |
| p3 | P3 | Поджелудочная Will `bIHbv24MWmeRgasZH58o` | А мне, поджелудочной, приходится работать активнее. Сигналов после еды слишком много. |
| p4a | P4 | Клетки Jessica `cgSgspJ2msm6clMCkdW9` | Мы, клетки, не просим конфету. Мы просим ровную, стабильную энергию. |
| p4b | P4 | Печень Harry `SOYHLrjzK2X1ezoPC6cr` | А я, печень, вижу, как вся система работает с нагрузкой. |
| p5a | P5 | Сосуды Liam `TX3LPaxmHKxFdv7VOQHJ` | Через нас, сосуды, всё доезжает до клеток. Мы не просто трубки. |
| p5b | P5 | Микрофлора Laura `FGY2WhTYpPnrIDTdsKH5` | И мы, микрофлора, — тоже часть обмена. |
| p5c | P5 | Рассказчик River | Сахар — это не один показатель. Это система. |
| s1 | S1 | Рассказчик River | Когда системе тяжело, ей нужна не волшебная кнопка, а поддержка сразу с нескольких сторон. |
| s2 | S2 | Компоненты Matilda `XrExE9yKIg1WjnnlVkGX` | Инулин поддерживает микрофлору. Куркумин помогает справляться с нагрузкой. Дигидрокверцетин поддерживает сосуды и антиоксидантную защиту. |
| s3a | S3 | Рассказчик River | Инуловит помогает встроить поддержку обменных процессов в комплексный подход — вместе с питанием и привычками. |
| s3b | S3 | Рассказчик River (тише) | Инуловит — БАД, не является лекарственным средством. |

Параметры TTS: `model_id=eleven_multilingual_v2`, `language=ru`, `stability=0.5`, `similarity_boost=0.75`, `style≈0.2–0.32` (персонажи выразительнее, диктор ровнее), `speed=0.95`.

---

# Вариант B — озвучка одним диктором (запасной, единый файл)

**Voice direction:**
```text
Russian voice-over. Warm, calm, trustworthy, explanatory, not salesy. Medium-low tempo, soft educational tone, emotionally reassuring but not dramatic. Clear articulation for a health education video. No hype, no pressure.
```

**Полный VO-текст (по порядку сцен P1→S3):**
```text
Когда энергия скачет, это чувствует не один орган — а вся система.

Мозг первым ловит нестабильность: туман, раздражительность, тяга к быстрому сахару. Это не лень.

Поджелудочной приходится работать активнее — сигналов после еды слишком много.

Клетки не просят конфету — они просят ровную, стабильную энергию. Печень видит перегрузку.

Через сосуды всё доезжает до клеток. А микрофлора — тоже часть обмена. Сахар — это не один показатель. Это система.

Когда системе тяжело, ей нужна не волшебная кнопка, а поддержка сразу с нескольких сторон.

Инулин поддерживает микрофлору. Куркумин помогает системе справляться с нагрузкой. Дигидрокверцетин поддерживает сосуды и антиоксидантную защиту.

Инуловит помогает встроить поддержку обменных процессов в комплексный подход — вместе с питанием, привычками и вниманием к себе. Инуловит — БАД, не является лекарственным средством.
```

**Параметры (ElevenLabs `text_to_speech`):**
```json
{
  "language": "ru",
  "model_id": "eleven_multilingual_v2",
  "stability": 0.62,
  "similarity_boost": 0.75,
  "style": 0.18,
  "use_speaker_boost": true,
  "speed": 0.94,
  "output_format": "mp3_44100_128"
}
```

> Совет: можно озвучивать одним файлом (проще синхронизировать на монтаже по паузам) или по сцене (8 коротких клипов) — под удобство монтажа.

---

# Монтаж (моста нет — вручную)

Kling выдаёт 8 клипов по 5 с, ElevenLabs — VO. Сборка вручную (или в видеоредакторе):
порядок P1→P5→S1→S3, наложить VO, overlay-заголовки и дисклеймер, добавить мягкую фоновую музыку
(музыка/монтаж/субтитры/апскейл технического моста не имеют — см. `ai-tool-selector`). Титры и дисклеймер — только оверлеем, не в кадрах.

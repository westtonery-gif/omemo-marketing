# Inulovit support pilot — prompts

Дата: 2026-07-17

## Задача

Пилотный 3-сценный финал для ролика в стиле тёплого 3D educational cartoon: не просто объяснить проблему скачков энергии/сахара, а показать мягкое «решение боли» — компоненты Инуловита приходят как команда поддержки обменных процессов.

## Style reference analysis

- Палитра: тёплая янтарно-коричневая внутренняя среда, мягкие оранжевые и золотые огни, розово-красные органические ткани, приглушённые зелёные/жёлтые акценты.
- Свет: мягкий cinematic glow, контровой свет, светящиеся частицы, ощущение «внутреннего мира организма».
- Композиция: крупные эмоциональные персонажи, центрированный герой, глубина фона, округлые формы, дружелюбный мульт-реализм.
- Ракурс: в основном eye-level / slightly low angle, как будто зритель внутри организма рядом с персонажами.
- Настроение: тревога → поддержка → спокойная координация.
- Запрещено переносить: медицинские обещания, графики «до/после», больничная эстетика, врач, фальшивые clinical proof бейджи, точные обещания результата.

## Global visual prompt for Nano Banana

Use this style for every scene:

```text
Cinematic 3D animated educational health cartoon, warm amber and soft copper lighting, friendly expressive organ and nutrient characters inside a stylized inner body world, rounded soft shapes, shallow depth of field, glowing particles, organic tunnel background, premium but approachable health education look, emotional faces, soft volumetric fog, Pixar-like quality without copying any specific franchise, no horror, no medical clinic, no charts, no before-after, no product bottle, no text, no letters, no logos, no watermark.
```

## Global negative prompt

```text
text, letters, captions, logos, watermark, product bottle, medicine bottle, pills as medicine, doctor, hospital, syringe, scary medical imagery, blood, disease, before and after, glucose monitor, clinical proof stamp, fake testimonial, sales banner, price, discount, photorealistic gore, flat lay, laptop, desk, notebook, unreadable typography
```

## Scene 01 — Support arrives as a team

### On-screen title for later overlay

```text
ПОДДЕРЖКА ПРИХОДИТ КОМАНДОЙ
```

### VO

```text
Когда системе тяжело, ей нужна не волшебная кнопка, а поддержка сразу с нескольких сторон.
```

### Nano Banana prompt

```text
Create a 16:9 keyframe in cinematic 3D animated educational health cartoon style. Inside a warm glowing inner body world, several tired but hopeful organ characters look toward three friendly nutrient-helper characters entering the scene like a calm rescue team. The helpers are abstract, not pills and not medicine: one soft fiber-like green helper representing inulin, one warm golden root-like helper representing curcumin, and one amber forest-flavonoid helper representing dihydroquercetin from Siberian larch. They carry gentle glowing support lights, not medical tools. Mood: relief is beginning, calm support, no miracle cure. No text, no labels, no logos, no product bottle.
```

### Kling prompt

```text
Animate this keyframe gently for 5 seconds. The three nutrient-helper characters walk forward slowly with warm glowing support lights. The tired organ characters subtly brighten and look relieved. Soft particles drift through the inner body world. Camera makes a slow cinematic push-in. Keep the same characters, same composition, no text, no logos, no medical tools, no product bottle.
```

## Scene 02 — Three zones of support

### On-screen title for later overlay

```text
МИКРОФЛОРА. КЛЕТКИ. СОСУДЫ.
```

### VO

```text
Инулин поддерживает микрофлору. Куркумин помогает системе справляться с нагрузкой. Дигидрокверцетин поддерживает сосуды и антиоксидантную защиту.
```

### Nano Banana prompt

```text
Create a 16:9 keyframe in the same cinematic 3D animated educational health cartoon style. Show the inner body as three connected friendly zones in one scene: a small cozy microbiota village with tiny helpful microbe characters receiving soft green fiber light; a group of round cell characters receiving warm golden support light; and a red-orange vessel pathway receiving amber protective glow. The three nutrient-helper characters from the previous scene gently connect the zones with thin streams of light. The scene should feel educational and systemic, not magical healing. No text, no labels, no arrows, no medical claims, no product bottle.
```

### Kling prompt

```text
Animate this keyframe for 5 seconds. Soft green, gold, and amber streams move gently from the three helper characters toward microbiota, cells, and vessel pathway. Microbe characters wave calmly, cells hold steady energy lights, vessel pathway glows softly. Keep motion slow, supportive, educational. No sudden cure effect, no text, no labels, no arrows, no logos.
```

## Scene 03 — The system becomes calmer

### On-screen title for later overlay

```text
ИНУЛОВИТ — ПОДДЕРЖКА ОБМЕННЫХ ПРОЦЕССОВ
```

### Small disclaimer for later overlay

```text
БАД. Не является лекарственным средством.
```

### VO

```text
Инуловит помогает встроить поддержку обменных процессов в комплексный подход — вместе с питанием, привычками и вниманием к себе. Инуловит — БАД, не является лекарственным средством.
```

### Nano Banana prompt

```text
Create a 16:9 final keyframe in the same cinematic 3D animated educational health cartoon style. The inner body world is calmer and more coordinated: brain character is less foggy, pancreas character is no longer panicking at the signal console, vessel paths glow evenly, cell characters hold steady warm energy lights, microbiota village is active and friendly. The three nutrient-helper characters stand with the group as calm support partners, not heroes, not doctors. Mood: understandable relief, steadier rhythm, system support. No text, no labels, no product bottle, no medical promise, no before-after.
```

### Kling prompt

```text
Animate this final keyframe for 5 seconds. The fog around the brain gently clears a little, the signal console lights become less chaotic, cells breathe calmly with steady warm energy lights, vessel pathway glows evenly, microbiota village moves softly in the background. The three nutrient-helper characters stand with the group, calm and supportive. Camera slowly pulls back to reveal the coordinated system. No text, no labels, no product bottle, no miracle cure effect.
```

## ElevenLabs VO prompt

### Voice direction

```text
Russian voice-over. Warm, calm, trustworthy, explanatory, not salesy. Medium-low tempo, soft educational tone, emotionally reassuring but not dramatic. Clear articulation for health education video. No hype, no pressure.
```

### VO text

```text
Когда системе тяжело, ей нужна не волшебная кнопка, а поддержка сразу с нескольких сторон.

Инулин поддерживает микрофлору. Куркумин помогает системе справляться с нагрузкой. Дигидрокверцетин поддерживает сосуды и антиоксидантную защиту.

Инуловит помогает встроить поддержку обменных процессов в комплексный подход — вместе с питанием, привычками и вниманием к себе.

Инуловит — БАД, не является лекарственным средством.
```

### Suggested ElevenLabs parameters

```json
{
  "tool": "text_to_speech",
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

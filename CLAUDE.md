# CLAUDE.md

Рабочее пространство маркетинговой команды бренда **OMEMO Health** (продукт — БАД «Инуловит»). Здесь хранится контекст бренда, SOP-процессы, шаблоны и готовые результаты маркетинговой работы (контент, креативы, аналитика, ресёрч).

Маркетинг-команда устроена как 4 AI-агента под управлением Marketing Orchestrator — см. «Индекс `_sop/`» ниже. Это не единственный проект OMEMO в `C:\Projects\` — см. «Смежные проекты».

## Структура проекта

| Папка | Назначение |
|---|---|
| `_context/` | Базовые файлы с контекстом бренда (см. ниже). Источник истины для голоса бренда, продукта, аудитории и ограничений. |
| `_sop/` | Стандартные операционные процедуры для 4 агентов (Marketing Orchestrator, AI Creator, SMM, Ozonologist) — см. индекс ниже. |
| `_templates/` | Переиспользуемые шаблоны. `_templates/media/` — фото/видео-шаблоны для AI Creator. |
| `_tasks/` | [queue.md](_tasks/queue.md) — общая очередь межагентных задач и хендоффов (реализация `_sop/13_orchestrator_task_routing.md`). Не для прямых запросов сотрудника внутри своего агента. |
| `analytics/` | Готовые результаты аналитики (пока пусто). |
| `content/` | Готовый текстовый контент (пока пусто). |
| `creatives/` | Готовые креативы/визуалы (пока пусто). |
| `research/` | Результаты ресёрча (пока пусто). |

Папки `analytics/`, `content/`, `creatives/`, `research/` — место сохранения финальных результатов по типу; при создании новых типов результатов заводи новую папку по тому же принципу, а не смешивай типы внутри одной.

В корне проекта также: [.mcp.json](.mcp.json) — реестр MCP-серверов (см. «Агенты и Skills» ниже), [setup-secrets.example.ps1](setup-secrets.example.ps1) — шаблон с плейсхолдерами; реальные ключи вписываются в локальную копию `setup-secrets.ps1` (в `.gitignore`, в репозиторий не попадает).

## Агенты и Skills (`.claude/`)

Первый реализованный агент — **AI Creator** ([.claude/agents/ai-creator.md](.claude/agents/ai-creator.md), v1, первая рабочая версия от 2026-07-16), с шестью skill'ами. Известные, осознанно отложенные ограничения архитектуры — в разделе Future Improvements внутри самого файла агента.

| Skill | SOP | Статус |
|---|---|---|
| [make-article](.claude/skills/make-article/SKILL.md) | `_sop/02_article_production.md` | Основан на реально работавшем конвейере |
| [make-visuals](.claude/skills/make-visuals/SKILL.md) | `_sop/03_visual_production.md` | Основан на реально работавшем конвейере |
| [make-video](.claude/skills/make-video/SKILL.md) | `_sop/04_video_production.md` | Новый, ещё не проверен практикой |
| [omemo-brand-guidelines](.claude/skills/omemo-brand-guidelines/SKILL.md) | — (сквозной, не привязан к одному SOP) | Форк официального `brand-guidelines` (github.com/anthropics/skills) под палитру/шрифт OMEMO; черновая палитра, не утверждённый брендбук |
| [ai-tool-selector](.claude/skills/ai-tool-selector/SKILL.md) | — (сквозной, используется внутри make-visuals/make-video) | Черновик; ни один внешний сервис не интегрирован, skill только фиксирует решение «каким инструментом», не вызывает его |
| [reference-analysis](.claude/skills/reference-analysis/SKILL.md) | — (сквозной, используется внутри make-visuals/make-video) | Черновик; структурирует анализ фото-референсов из `_templates/media/`, видео-раздел пока неактуален (видео-референсов нет) |

Бриф для AI Creator — по форме [_templates/brief-template.md](_templates/brief-template.md).

Второй реализованный агент — **SMM** ([.claude/agents/smm.md](.claude/agents/smm.md), v1, первая рабочая версия от 2026-07-16). С 2026-07-17 у скилла трендов есть реальные данные (MCP `apify`, требует `APIFY_TOKEN`); остальные три скилла — по-прежнему заглушки:

| Skill | SOP | Статус |
|---|---|---|
| [smm-trend-research](.claude/skills/smm-trend-research/SKILL.md) | `_sop/05_smm_trend_research.md` | Подключён MCP `apify` (`mcp__apify__*`): тренды TikTok/Instagram, хэштеги, конкуренты, Google Trends. Telegram/VK — пока через WebSearch |
| [smm-content-planning](.claude/skills/smm-content-planning/SKILL.md) | `_sop/06_smm_content_planning.md` | Заглушка |
| [smm-post-production](.claude/skills/smm-post-production/SKILL.md) | `_sop/07_smm_post_production_publishing.md` | Заглушка |
| [smm-performance-review](.claude/skills/smm-performance-review/SKILL.md) | `_sop/08_smm_performance_review.md` | Заглушка |
| `dataviz` (готовый, github.com/anthropics/skills) | — | Визуализация для `performance_review.md`; требует установки marketplace-плагина, не подтверждено |
| `internal-comms` (готовый, github.com/anthropics/skills) | — | Формат рассылки контент-плана внутри команды; требует установки marketplace-плагина, не подтверждено |

Шаблоны постов: [_templates/post-telegram-template.md](_templates/post-telegram-template.md), [_templates/post-vk-template.md](_templates/post-vk-template.md) — структура полей, без подтверждённых технических лимитов платформ.

Отдельного шаблона брифа для SMM не создано — задачи принимаются как короткое описание, тип задачи определяется агентом по смыслу (см. `smm.md`).

Третий реализованный агент — **Marketing Orchestrator** ([.claude/agents/marketing-orchestrator.md](.claude/agents/marketing-orchestrator.md), v1, первая рабочая версия от 2026-07-16), с двумя skill-заглушками:

| Skill | SOP | Статус |
|---|---|---|
| [orchestrator-task-routing](.claude/skills/orchestrator-task-routing/SKILL.md) | `_sop/13_orchestrator_task_routing.md` | Механика вызова реализована (`_tasks/queue.md` + `Agent`/`ask_ozonologist`); сам skill-файл — по-прежнему тонкая заглушка, не переписан |
| [orchestrator-topic-selection](.claude/skills/orchestrator-topic-selection/SKILL.md) | `_sop/01_topic_selection.md` | Заглушка, работает только для темы, заданной напрямую (банк тем физически отсутствует в проекте) |
| `internal-comms` (готовый, github.com/anthropics/skills) | — | Формат финального отчёта цепочки; требует установки marketplace-плагина, не подтверждено |
| `dataviz` (готовый, github.com/anthropics/skills) | — | Визуализация сводки статусов по нескольким агентам/цепочкам; требует установки marketplace-плагина, не подтверждено |

Marketing Orchestrator не создаёт контент и не выполняет работу других агентов — только маршрутизирует задачи без явного адресата и строит цепочки между AI Creator/SMM/Ozonologist (см. «Прямой запрос vs межагентная передача» в `_sop/00_marketing_pipeline.md`).

Четвёртый агент в команде — **Ozonologist** ([.claude/agents/ozonologist.md](.claude/agents/ozonologist.md)) — не Claude Code subagent и не новая реализация: это только контракт для уже существующего, отдельно развёрнутого приложения `C:\Projects\omemo-ozon` (см. «Смежные проекты»). У него нет `tools` и нет skill'ов в `.claude/skills/`.

**С 2026-07-17 есть технический мост** — MCP-сервер `ozonologist-bridge` (отдельный проект `C:\Projects\ozonologist-mcp`, не модифицирует и не дублирует Ozonologist, только вызывает его существующий `/api/agent-chat` по HTTP), зарегистрирован в [.mcp.json](.mcp.json). Инструмент `ask_ozonologist` подключён к `tools` Marketing Orchestrator — теперь он может вызвать Ozonologist программно, но только если приложение `omemo-ozon` запущено (`npm run dev`); если нет — по-прежнему Redirect на выполнение человеком.

**Также с 2026-07-17** — технические мосты AI Creator к внешним AI-сервисам, все зарегистрированы в [.mcp.json](.mcp.json) и закрывают три шага из таблицы кандидатов в [ai-tool-selector/SKILL.md](.claude/skills/ai-tool-selector/SKILL.md):

| Шаг | MCP-сервер | Инструменты | Нужный ключ |
|---|---|---|---|
| Кадры/изображения (дефолт — Nano Banana) | `nanobanana` (официальный `nanobanana-mcp-server`, Google Gemini API) | `mcp__nanobanana__*` | `GEMINI_API_KEY` |
| Анимация кадров в видео (Kling) | `kling-mcp` (своя обёртка на официальный Kling API, один ключ; проект `C:\Projects\kling-mcp`) | `mcp__kling-mcp__*` | `KLING_API_KEY` |
| Озвучка (ElevenLabs) | `elevenlabs` (официальный `elevenlabs-mcp`) | `mcp__elevenlabs__*` | `ELEVENLABS_API_KEY` |

Музыка, монтаж, апскейл, субтитры, а также Midjourney/Flux/DALL-E как альтернативы кадрам — по-прежнему без моста. Все ключи — через локальный `setup-secrets.ps1` (шаблон — [setup-secrets.example.ps1](setup-secrets.example.ps1)) в корне проекта; без соответствующего ключа сервер не запускается. Ни один ключ в `.mcp.json` не хранится — только `${VAR}`-плейсхолдеры.

**Также с 2026-07-17** — мост **SMM** к аналитике трендов: MCP-сервер `apify` ([.mcp.json](.mcp.json), `mcp__apify__*`, требует `APIFY_TOKEN`) с акторами под тренды TikTok/Instagram (хэштеги, звуки, конкуренты) + Google Trends. Питает [smm-trend-research](.claude/skills/smm-trend-research/SKILL.md). Telegram/VK и публикация — пока без моста (см. бизнес-план `OMEMO-AI-tools-business-plan.docx`). Экономическое обоснование всех сервисов — там же.

## Ключевые правила

- **Голос бренда обязателен.** Любая генерация текста/контента должна следовать гайдам из `_context/`. Перед генерацией контента подгружай релевантные файлы из `_context/` — не все сразу, а те, что напрямую относятся к задаче (см. таблицу ниже).
- **Skills — brand-agnostic.** При создании skills в `.claude/skills/` они должны описывать только workflow/процесс (например, «как писать пост для Pikabu» как процесс), но не зашивать в себя факты о бренде, продукте или compliance-формулировки — эти данные skill должен подтягивать из `_context/` во время выполнения.
- **Agents — brand-agnostic, чёткая роль.** При создании агентов в `.claude/agents/` у каждого должна быть ясная, непересекающаяся с другими агентами зона ответственности. Бренд-специфику агент также получает через `_context/`, а не через собственный prompt.
- **Не изобретать факты о бренде.** Если данных нет в `_context/` (см. разделы «Missing information» в каждом файле) — не додумывать миссию, историю, цифры, цены и т.п. Отмечать явно, что данные отсутствуют, и просить подтверждения у тимлида.
- **Не изобретать процессы.** Каждый SOP в `_sop/` помечен статусом: опирается на реально работающий конвейер/приложение или это целевой дизайн со слов владельца продукта, ещё без операционной истории. Не выдавать целевой SOP за проверенную практику.
- **Проверять смежные проекты перед тем, как звать что-то «пробелом».** Часть того, что выглядит недостающим в `omemo-marketing`, на самом деле уже реализовано в соседнем проекте (контент-конвейер, Ozonologist) — см. «Смежные проекты» ниже, прежде чем документировать процесс с нуля.

## ⚠ Критично: продукт — БАД, не лекарство

Инуловит — биологически активная добавка, не лекарственное средство. Все формулировки о продукте — через «поддержку», никогда через «лечение», «результат к сроку» или замену терапии. Полная таблица безопасных замен — в `_context/04_restrictions.md`.

**Известный конфликт**: официальный сайт (omemo-health.ru) использует более сильные формулировки («поддержка при диабете 2 типа», «снижает сахар», обещания результата к неделе/месяцу), чем разрешает внутренний compliance-свод. Это расхождение зафиксировано в `_context/02_products.md` («Конфликт формулировок») и `_context/04_restrictions.md` — **не копировать формулировки сайта автоматически**, при сомнении сверяться с тимлидом, а не с текстом сайта.

**Также зафиксировано** в `_context/04_restrictions.md`: агрессивная performance-ветка продвижения (прямые продажи в лоб, формат «до/после») признана нецелевым/устаревшим приоритетом бренда, если тимлид не подтвердит обратное. Приоритетна логика «сначала объяснение и доверие, потом продукт».

## Индекс `_context/`

| Файл | Что внутри | Когда подгружать |
|---|---|---|
| [00_brand.md](_context/00_brand.md) | Позиционирование и характер бренда: «мы объясняем, а не продаём», тон, целевая эмоция, визуальная концепция на уровне идеи | Любая задача на позиционирование, тон или общий смысл коммуникации |
| [01_company.md](_context/01_company.md) | Юрлицо, реквизиты, производство, сертификаты, соцсети, стратегическая последовательность запуска, нужные роли команды | Юридические/официальные упоминания компании, вопросы про роли и приоритеты запуска |
| [02_products.md](_context/02_products.md) | Состав, факты о продукте, правила подачи, история происхождения, конфликт формулировок сайта vs compliance | Любой контент, упоминающий продукт |
| [03_audience.md](_context/03_audience.md) | Сегменты, боли, страхи, мотивации, вопросы аудитории | Адаптация тона/аргументации под читателя |
| [04_restrictions.md](_context/04_restrictions.md) | Таблица безопасных замен, обязательный дисклеймер, визуальные и канальные ограничения, ограничение на агрессивный performance-подход | **Всегда** при генерации контента о продукте — финальная проверка перед публикацией |
| [05_visual_guidelines.md](_context/05_visual_guidelines.md) | Цвета, шрифт, логотип, стилевые принципы для иллюстраций | Генерация/оценка визуального контента |
| [06_faq.md](_context/06_faq.md) | Черновой FAQ (не официальный, составлен вручную) | Площадки, требующие блока FAQ |

Все файлы `_context/` — черновики, собранные автоматически, с разделом «Missing information» и статусом проверки. Приоритетный источник при расхождениях — `C:\Projects\Omemo-Knowledge\OMEMO Strategic Summary.md` (см. «Смежные проекты»). Перед использованием в публичных материалах — сверка с тимлидом, особенно для медицинских формулировок.

## Индекс `_sop/`

```
Marketing Orchestrator
│
├── AI Creator   (статьи, визуалы, видео)
├── SMM          (тренды → план → продакшн/публикация → разбор результатов)
└── Ozonologist  (карточка, реклама, отзывы, аналитика)
```

| SOP | Владелец | Статус |
|---|---|---|
| [00_marketing_pipeline.md](_sop/00_marketing_pipeline.md) | — (индекс) | Карта всех процессов, философия «агент = AI-рабочее место» |
| [01_topic_selection.md](_sop/01_topic_selection.md) | Marketing Orchestrator | Опирается на реально работающий конвейер |
| [02_article_production.md](_sop/02_article_production.md) | AI Creator | Опирается на реально работающий конвейер |
| [03_visual_production.md](_sop/03_visual_production.md) | AI Creator | Опирается на реально работающий конвейер |
| [04_video_production.md](_sop/04_video_production.md) | AI Creator | Целевой процесс, без операционной истории |
| [05_smm_trend_research.md](_sop/05_smm_trend_research.md) | SMM | Целевой процесс, без операционной истории |
| [06_smm_content_planning.md](_sop/06_smm_content_planning.md) | SMM | Целевой процесс, без операционной истории |
| [07_smm_post_production_publishing.md](_sop/07_smm_post_production_publishing.md) | SMM | Целевой процесс, без операционной истории |
| [08_smm_performance_review.md](_sop/08_smm_performance_review.md) | SMM | Целевой процесс, без операционной истории |
| [09_ozon_listing_management.md](_sop/09_ozon_listing_management.md) | Ozonologist | Приложение есть; только чтение товаров, записи в карточку нет |
| [10_ozon_advertising_promotions.md](_sop/10_ozon_advertising_promotions.md) | Ozonologist | Приложение есть; инструментов для рекламы/акций нет |
| [11_ozon_reviews_customer_service.md](_sop/11_ozon_reviews_customer_service.md) | Ozonologist | Приложение есть; инструментов для отзывов нет |
| [12_ozon_analytics_competitors.md](_sop/12_ozon_analytics_competitors.md) | Ozonologist | Самый развитый: реальная аналитика + Formula Engine + rule-based диагностика; конкуренты — mock |
| [13_orchestrator_task_routing.md](_sop/13_orchestrator_task_routing.md) | Marketing Orchestrator | Частично реализован: `_tasks/queue.md` + вызов через `Agent`/`ask_ozonologist`, ни разу не использован в реальном прогоне |

Каждый SOP помечает свой статус (`Status`) явно — сверяться с ним, а не с этой таблицей, если нужна точность.

## Смежные проекты

`omemo-marketing` — один из нескольких проектов OMEMO в `C:\Projects\`. Не дублировать их внутренности здесь, а ссылаться:

| Проект | Что это | Зачем нужен omemo-marketing |
|---|---|---|
| `C:\Projects\omemo-content-factory` (зеркало — `Omemo-\omemo-content-factory`) | Реальный редакционный конвейер статей/визуалов (agents/, skills/, content_plan/) | Источник для [[01_topic_selection]]–[[03_visual_production]] |
| `C:\Projects\omemo-ozon` | Реальное приложение Ozonologist (Next.js чат + Telegram-бот, GPT-5.5, Ozon Seller API) | Источник для [[09_ozon_listing_management]]–[[12_ozon_analytics_competitors]]. GitHub: westtonery-gif/omemo-ozon |
| `C:\Projects\Omemo-Knowledge` | Экспорты переписок по стратегии OMEMO + `OMEMO Strategic Summary.md` (сводка) | Приоритетный источник для `_context/`, если расходится с сайтом |
| `C:\Projects\Omemo-` | Клон публичного репозитория с активами бренда (лого, лендинг, PDF-сертификаты) | Источник для `_context/05_visual_guidelines.md`, `01_company.md` |
| `C:\Projects\ozonologist-mcp` | MCP-мост к `/api/agent-chat` приложения Ozonologist (не модифицирует его) | Даёт Marketing Orchestrator реальный программный вызов Ozonologist через `ask_ozonologist`, см. [.mcp.json](.mcp.json) |

При работе над SOP или контекстом — сначала проверить, не решена ли задача уже в одном из этих проектов, а не описывать процесс с нуля.

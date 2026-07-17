---
name: orchestrator-topic-selection
description: Выбирает/принимает тему для длинного редакционного материала, определяет площадки, режим и уровень бренда, создаёт входной файл для AI Creator. Используй для задач Marketing Orchestrator, связанных с запуском статьи/материала под конкретную тему.
---

# Orchestrator Topic Selection

Реализует `_sop/01_topic_selection.md`. Прочитай SOP перед выполнением — там весь workflow и Validation Checklist. Required Context и Outputs — см. в самом SOP, здесь не дублируются.

Заглушка v1: работает только для темы, заданной напрямую пользователем (SOP шаги 1-2, 5-14). Работа с банком тем (`content_plan/topic_bank.md`/`topic_status.md`, SOP шаги 3-4) невозможна — этих файлов физически нет в проекте `omemo-marketing` (есть только в соседнем `omemo-content-factory`, см. Related SOP в `01_topic_selection.md`). См. Future Improvements в `.claude/agents/marketing-orchestrator.md`.

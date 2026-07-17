---
name: orchestrator-task-routing
description: Определяет исполнителя для задачи без явного адресата, разбивает сложную задачу на подзадачи и строит цепочку выполнения между AI Creator/SMM/Ozonologist. Используй для задач Marketing Orchestrator, требующих маршрутизации или межагентного хендоффа.
---

# Orchestrator Task Routing

Реализует `_sop/13_orchestrator_task_routing.md`. Прочитай SOP перед выполнением — там весь workflow (определение типа запроса → маршрутизация → разбиение на подзадачи → передача → сбор статуса) и Validation Checklist. Required Context и Outputs — см. в самом SOP, здесь не дублируются.

Заглушка v1: технический механизм общей очереди задач (шаги 5-7 SOP) не реализован — см. Future Improvements в `.claude/agents/marketing-orchestrator.md`. В v1 маршрутизация и передача задач выполняются процедурно, по правилам из `marketing-orchestrator.md` (Redirect/Reject/цепочки), без автоматизированной очереди.

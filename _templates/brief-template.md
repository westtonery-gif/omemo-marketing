# Brief Template

Заполняется Marketing Orchestrator при хендоффе задачи AI Creator, либо самим AI Creator — при достраивании короткого запроса сотрудника (см. `.claude/agents/ai-creator.md`).

```
Формат: статья / пост / карусель / видео-сценарий
Тема:
Цель:
Площадка: site / dzen / pikabu / woman / vc / соцсеть (если применимо)
Режим: sales_article / editorial / editorial_sales / educational_sales / community_native / founder_post / analytical_sales / product_logic / discussion
Уровень бренда: none / indirect / soft / open
Источник задачи: хендофф от Marketing Orchestrator / прямой запрос сотрудника
Ограничения: (если есть, сверх стандартных из _context/04_restrictions.md)
Визуалы: да / нет
Показывать продукт: да / нет / мягко
```

Значения «Режим» и «Уровень бренда» и правила их применения по площадкам — см. `_sop/02_article_production.md` и `_sop/01_topic_selection.md`; здесь не переопределяются повторно.

Если поле неизвестно на момент постановки задачи — не придумывать значение, оставить пустым и явно зафиксировать в `review_notes.md`, что поле не было задано. Для «Режим» и «Уровень бренда» — см. также «Минимально необходимые данные» в `.claude/agents/ai-creator.md`: эти два поля нельзя домысливать наугад, если контент открыто упоминает продукт/бренд.

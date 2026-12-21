# Django / DRF

| Topic | Rule |
| --- | --- |
| Layout | `views.py` views only; `mixins.py` for mixins; `helpers.py` / `services.py` for logic; `management/commands/`; tests in the app's `tests/` package |
| Access | Reuse the project's mixins (staff, superuser, staff-or-owner), e.g. `class X(StaffMixin, PermissionMixin, View)`. Non-staff on staff pages → 404 |
| Constants | `TextChoices` / `IntegerChoices` declared once |
| Validation | Forms or DRF serializers; `ModelSerializer` with explicit `fields`, never `__all__` on private models |
| DRF | Permission classes on every viewset, `get_queryset()` scoped to the user, pagination on every list |
| Queries | `select_related` for FK/one-to-one, `prefetch_related` for reverse FK/M2M, `only()` for wide rows; check with Django Debug Toolbar |
| Idempotency | `transaction.atomic()` + `select_for_update()`, or a unique constraint |
| Settings | Use the project's existing env loader (`django-environ` or settings); never hard-code secrets in code |
| Templates | `{# #}` is single-line only; multi-line → `{% comment %}…{% endcomment %}` or the text renders (or breaks the page). Verify with `get_template("x.html")`; `manage.py check` does not compile templates |
| Migrations | Generate only after the schema change is agreed; the owner runs `migrate`; check SQL with `sqlmigrate` (not for `RunPython`); gitignored migrations are never committed |
| Security | `manage.py check --deploy`; no `csrf_exempt` or `mark_safe` without a written reason |

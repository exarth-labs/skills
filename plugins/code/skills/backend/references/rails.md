# Rails

| Topic | Rule |
| --- | --- |
| Layout | Thin controllers; logic in models, concerns or service objects; jobs in `app/jobs`; tests in `test/` or `spec/` as the project already does |
| Access | `before_action` + the project's policy library (Pundit, CanCanCan); scope queries through the current user (`current_user.company.invoices`) |
| Input | Strong parameters (`params.require(...).permit(...)`) |
| Output | Serializers or jbuilder with explicit attributes |
| Constants | `enum` on the model, declared once |
| Queries | `includes` / `preload` against N+1; the Bullet gem in development |
| Idempotency | `transaction` + `lock!`, or a unique index |
| Settings | Credentials or ENV; never in code |
| Templates | ERB `<%= %>` escapes; `raw` / `html_safe` need a written reason |
| Migrations | Never edit a run migration; strong_migrations gem for lock checks; owner runs it |
| Security | `brakeman`, `bundle audit` |

# Laravel

| Topic | Rule |
| --- | --- |
| Layout | Thin controllers; logic in `app/Services` or actions; validation in Form Requests; jobs in `app/Jobs`; tests in `tests/Feature` and `tests/Unit` |
| Access | Policies and Gates (`$this->authorize()`), middleware for routes; scope queries to the user's tenant |
| Output | API Resources with explicit fields; `$hidden` on models with private data |
| Constants | PHP enums (backed enums) declared once |
| Queries | Eager load with `with()`; turn on `Model::preventLazyLoading()` in dev; check with Debugbar or Telescope |
| Mass assignment | `$fillable` lists; never `$guarded = []` on models users can write to |
| Idempotency | `DB::transaction()` + `lockForUpdate()`, or a unique index |
| Settings | `config/*.php` reading `env()`; never call `env()` outside config |
| Templates | Blade `{{ }}` escapes; `{!! !!}` needs a written reason |
| Migrations | Never edit a run migration; review with `php artisan migrate --pretend`; owner runs it |
| Security | `composer audit`; CSRF on all web forms |

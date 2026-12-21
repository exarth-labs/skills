# Node: Express, NestJS, Next.js

| Topic | Rule |
| --- | --- |
| Layout | Routes/controllers for HTTP only; logic in services; DB access in one data layer; Next.js: server-only code in `server/` or route handlers, never in client components |
| Access | Express middleware or Nest guards on every route; Next.js: check the session inside every route handler and server action, not only in middleware |
| Validation | Zod / class-validator / Joi schemas at the boundary; use the parsed value, never `req.body` directly |
| Output | Explicit DTOs or `select`; never return a whole ORM row with private fields |
| Constants | TypeScript `as const` objects or enums, declared once |
| Queries | Prisma `include`/`select`, TypeORM `relations`, or a DataLoader against N+1; log queries in dev to check |
| Errors | One error handler; users get generic messages, stack traces go to logs |
| Idempotency | DB transaction + row lock, or a unique index; idempotency keys on payment endpoints |
| Settings | Env validated at startup (Zod); `NEXT_PUBLIC_` only for values safe in the browser |
| Migrations | Prisma Migrate / TypeORM / Knex: never edit an applied one; review the SQL file; owner runs it |
| Security | `npm audit` (or pnpm/yarn), `helmet`, rate limiting on auth routes, CORS from an origin list |

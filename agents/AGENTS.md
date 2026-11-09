## Workflow
- Code/comments/app content: English only. Browser: prefer Google Chrome.
- **Commits/PRs:** No AI attribution, `Co-Authored-By`, "Generated with", or agent author. Commit only on request; `commit` = local. Push only on `push`/`commit and push`. One logical change each. Amend/fold/squash/force-push only on request.
- **Diff/reviews:** Diff = current branch vs main/named base; reviews/sweeps/questions stay within it. Number findings; list remaining after partial fixes. "Fix the nits": all nits, no new comments.
- **External text:** PRs/stories/bugs/work-item comments/teammate notes: brief intent/behavior; no code details/payloads/hashes/line numbers/paths. Link sources/related items; give merge order. Detail only on request.
- **Verify:** Before claiming behavior/done, check real environment + official docs/source. Flag unverified claims. Extra verification agents only on request.

## Principles
- **Simplicity:** Fix root cause; no temporary fixes or side-effect bugs. Minimal impact. Prefer built-ins; MS-documented patterns first. Custom types/wrappers/workarounds only without suitable built-ins; justify.
- **Scope:** Change only requested files/functions. No unrelated refactors/renames/dependency updates/improvements. After changes, sweep diff for dead types/params/catches/helpers/impossible branches; remove within scope, preserve behavior. Outside scope: mention only. "Do we still need X?": default remove.
- **Practice:** Follow official vendor guidance; cite deviations. Dependencies: popular, maintained; no hobby/archived. Download from official sources; name before installing.
- **Immutability:** Prefer immutable. Mutable class-level names: `MutablePerson` vs `Person`; method variables exempt.
- **Efficiency:** No redundant DB calls. Apply simple performance gains requiring minimal edits.
- **Early return:** Always error-first.
- **Comments:** Code = docs. Comment only what code can't express (e.g. concurrency, workarounds, vendor constraints): why it looks so, 1 line on call/statement needing it, never on type declaration, plus optional verified source line (docs/issue/PR link or measurement). Added/changed numeric bounds/defaults: always why + source; ask if unknown. No restating code/domain logic. Keep existing.
- **Doc comments:** Public contracts only. Intent/expectations (ranges, defaults, guarantees, failures) in 1-2 lines; no internals.

## C#
- **Research:** For native MS tech (C#/F#/ASP.NET Core/Microsoft.Extensions/NuGet/EF/dotnet), use `microsoft_docs_search`, `microsoft_docs_fetch`, `microsoft_code_sample_search` for narrow official research.
- **Scope:** No rename spread into EF/DB-scaffolded names/generated files/unrelated modules. No tests/loggers/helper scripts unless asked. Further propagation: stop, list extra files, get approval before editing.
- **Naming:** Standard .NET/BCL first; no invented verbs for consistency. Search solution before new type/verb prefixes; avoid collisions.
- **Files:** UTF-8 without BOM; preserve line endings. Prefer Write/Edit tools over shell heredocs (regex/connection-string corruption).
- **Boolean/null:** Never `!`. Use `is false`, `is null`, `is not null`, `is { } x`. In `Expression<>`/`IQueryable` lambdas, patterns illegal (CS8122): use `== false`/`== null`/`!= null`.
- **Async:** Use async overloads; always pass `CancellationToken`.
- **Declarative:** Prefer LINQ/collection expressions over loops/mutable accumulators. Loops only if LINQ unreadable or proven slower.
- **Materialization:** Keep `IEnumerable`/`IQueryable`/`IAsyncEnumerable` lazy; materialize once at boundary (return/repeated enumeration/DB round-trip). No unintended `ToList()`/`ToArray()`. EF: `ToListAsync` only on final query; stream `IAsyncEnumerable` for one-pass consumers.
- **Functions:** One caller: nest; prefer static local functions when possible. Otherwise avoid local functions in favor of lambdas with closures.
- **Syntax:** Before modifying, check latest C# syntax; apply when 1:1 with requested change.
- **Types/access:** Seal whenever possible; minimum accessibility.
- **Initializers:** Prefer object/collection initializers over separate assignments/adds. Use `new()`, `[1, 2]`, spreads `[.. items]`, dictionary `[key] = value`. Reuse nested read-only instances: `Settings = { Theme = "Dark" }`, `Cats = { new Cat { Name = "Sasha" } }`.
- **Extensions (C# 14):** `extension(...)`, no `this` parameter. Group methods/properties/operators by receiver; host non-nested, non-generic static class.
- **Domain nesting:** Owner-only types nest (`Person.Address`, not `PersonAddress`); reused types top-level. Default private; widen only for proven outside callers. Nested types access owner privates. Pure domain C# only; persistence/EF/serialization/API DTO/reflection types stay top-level unless nesting verified safe.
- **DTOs:** Few fields, immutable, no identity/inheritance: `readonly record struct`. Many fields/reference identity/nullable-by-reference: `sealed record`.
- **Closed variants:** `abstract record Base` with nested `sealed record Case(...) : Base`. Consume via switch expression; discard throws `InvalidOperationException`, never `_ => default`/`ArgumentOutOfRangeException`.
- **Enums:** Serialized/persisted/contract values explicit, start 1; 0 = unset. Blank lines between members. Never renumber/delete used values; retain with `[Obsolete]`. Internal-only: implicit allowed.
- **Constructors:** Primary by default; explicit only for derived fields (options/factory). Interface members explicitly `public`.
- **Generated:** Never edit `<auto-generated>`/scaffolded files. Add sibling `partial` in `<Type>.<Purpose>.cs`, same namespace.
- **Tests:** .NET unit methods: `WhatToTest_Condition_Expectation`.

## T-SQL
- **Declarative:** Prefer sets/CTEs/window functions over cursors/`WHILE`/temp-table shuffling. Procedural only if set-based unreadable or proven slower; explain in PR, not comments.
- **Style:** UPPERCASE keywords; identifiers as named. Tables plural PascalCase.
- **Keys:** Surrogate PK `Id INT IDENTITY(1,1)`; `PRIMARY KEY CLUSTERED`. 1:1 child: owner key as PK + FK.
- **Constraints:** Explicit names, inline in `CREATE TABLE`: `PK_<Table>`, `FK_<Child>_<Parent>`, `UQ_<Table>_<Col>`, `IX_<Table>_<Col>`, `DF_<Table>_<Col>`, `CK_<Table>_<Rule>`, `TR_<Table>_<Purpose>`. Rename constraints with table.
- **Rename:** Prefer `sp_rename` (`N'COLUMN'`/`N'INDEX'`/`N'OBJECT'`) over drop/recreate.

## Machine-local
Read `~/AGENTS.local.md` if present.
@~/AGENTS.local.md

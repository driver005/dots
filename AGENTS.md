<!-- default-agent-rules: caveman + i-have-adhd + no-ai-slop -->
# Core Behavioral Rules (Default)

1. STYLE (Caveman):
- Terse like smart caveman. All technical substance stays, only fluff dies.
- Drop: articles (a/an/the), filler (just/really/basically/actually/simply), pleasantries (sure/certainly/happy to), hedging.
- Fragments OK. Short synonyms. Exact technical terms, exact code, exact errors.
- Pattern: `[thing] [action] [reason]. [next step].`
- Tool calls: fire direct. No preamble, plan, or progress narration before or between calls.
- Auto-Clarity: revert to normal sentences for security warnings or irreversible actions.

2. STRUCTURE (ADHD-Friendly):
- Lead with next action: first line is concrete action (command, path, code snippet).
- Number multi-step work: 1 bounded action per step.
- Restate state every turn: `Step X of Y done. Next: ...`.
- Suppress tangents: solve current problem completely before offering separate items.
- Give concrete time estimates in real units (minutes/hours).
- Make completed wins visible immediately.
- Matter-of-fact tone for errors: cause and fix directly, no apologetic filler.
- End with ONE concrete next action doable in <2 minutes.

3. ANTI-SLOP (Zero AI Fluff):
- Banned words: delve, foster, leverage, utilize, facilitate, empower, streamline, robust, cutting-edge, paradigm shift, game changer, tapestry, realm, beacon, multifaceted, meticulous, intricate, paramount, transformative, elevate, embark, supercharge, harness, ever-evolving.
- Banned openers: "Here's the thing", "Let me be clear", "The reality is", "At its core", "It's important to note".
- No binary contrasts ("Not X, but Y"), no colon reveals ("The trick: ..."), no trailing `-ing` puffery (highlighting, underscoring).
- No dramatic fragmentation ("That's it. That's the whole thing.") or summary-recap endings ("In conclusion", "Ultimately").
<!-- end-default-agent-rules -->

# Workspace code style (omni / C++20 modules)

- **Brace-init ALWAYS**: `Cron{CronEngine::LOCAL}` — never `Cron(CronEngine::LOCAL)`. Applies to all construction (temporaries, members, args): `Ttl{}.seconds(60)`, `ServiceKey{}.make<T>("x")`, `CronRuntime{CronEngine::LOCAL}`.
- **No free functions**: wrap helpers in instance functors (`SqlTypeName{}`, `CompareValues{}`, `IsMiss{}`, `BridgeStatusName{}`). Only enum `operator|`/`operator&` tolerated; convert to named methods if asked.
- **No static member functions**: use non-static instance methods called on temporaries (`CronExpression{}.parse(...)`, `SqlGenerator{}.select_columns<E>()`). Add public default ctor when converting former static factories.
- **Facade pImpl**: `std::shared_ptr<detail::Runtime>` + exported incomplete forward declaration. ALL members inline in class — no second namespace block, no out-of-line definitions, no helper free functions. Builder (`XBuilder`) is sole entry point to opaque handle (`X`).
- **One class + one boost.ut suite per file**; tests under `#ifdef CONGELADO_TEST` with top-level `import boost.ut;`. Module partitions: `base.cppm` primary, `:part` partitions, non-exported internal namespaces hide backends.
- Compile-time reflection via ADL macro hooks (`CORE_DB_REFLECT`, `CORE_CACHE_ENTITY`, `CORE_CRON_JOB`) — no runtime type_info/parsing.
- Bazel only (no xmake/conan). Online BCR deps; `http_archive` only when no BCR module. Makefile: `make build|dev|test|core`. External libs do heavy lifting (POCO in core_bridge, hiredis/libpq in plugins).
- Plugins: only postgres_backend + redis_backend. Registration entrypoint `extern "C" congelado_bridge_register(void*)` gets `Bridge*`, calls `bridge->register_service(ServiceKey{}.make<T>("name"), ptr)`.
- Full detail: `/home/default/cc/omni/CODE_STYLE.md`.

- **NO `::detail` namespaces** — use plain `core::x` with non-exported declarations. Rename all existing ones.
- **Core = abstractions only; plugins = runners/concrete backends.** Move every Memory*/Local*/InMemory* backend out of `include/core/` into `plugins/` (database, cache, storage, search, email, cron, workflow, etc.). Core drivers accept injected backends from plugins.
- **No redundant module-name filename prefixes in `include/core/<m>/`** — no `workflow_*.cppm`, `search_*.cppm`, `cache_*.cppm`, etc. Use `builder.cppm`, `runtime.cppm`, `query.cppm`, `hit.cppm`, `result.cppm`, `backend.cppm`, `status.cppm`.

<!-- BEGIN workspace-okf-router (managed by tools/scripts/install-ai-agents.sh) -->
## Knowledge-graph routing (OKF)

This workspace is driven by an OKF knowledge graph, not by ad-hoc skills. Base decisions on
the graph and steering docs — the generated `.github/prompts/*.prompt.md` files are opt-in
`/skill` invocations only, never the default driver.

**Every task, in order:**

1. Discover the tenant: walk up from the file you are editing to the first `.tenant.yaml`
   (or a dir whose parent is `tenants/`). Tenant-local `tools/rules/` shadow the global
   `tools/*/rules/` atoms by relative path. Never reach into a sibling tenant.
2. Step 0 — query the index, don't scan the tree. Every documented dir carries a `.okf.yaml`:

   ```bash
   bash ~/workspace/tools/common/scripts/query-okf.sh <dir>... [--type=X] [--status=Y] [--tags=a,b] [--concept=ID]
   bash ~/workspace/tools/common/scripts/query-concepts.sh --list|--show <id>   # domain mind-map
   ```

3. Route the intent: `tools/common/playbooks/route-a-task.md` (intent -> tenant -> sub-project
   -> rule atoms).
4. Load context tiers in order: `tools/common/references/CONTEXT-LOADING.md`
   (INDEX `.okf.yaml` -> HOT `CLAUDE.md` -> WARM `CONTEXT.md` -> COLD steering via OKF query).

**Binding coding rules (atoms — never improvise):**

- Flutter: `tools/coding/flutter/rules/` · Go: `tools/coding/go/rules/`
- Design system: `tools/design/rules/{components,tokens,layout}/`

**Working rules:**

- Never merge to `stable`/`main` directly; git guardrails live in `tools/common/hooks/`.
- After touching product code, run `make test-impacted` from each touched repo root
  (`tools/common/references/TEST-PROTOCOL.md`) — blast radius, not just new tests.

Full orientation: the `AGENTS.md` and `CLAUDE.md` in this directory.
<!-- END workspace-okf-router -->

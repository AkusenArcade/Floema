# Floema

A terminal emulator on Genoma (Luau over Genoma's Rust services), part of the
Bioma ecosystem. `docs/plan.md` is the source of truth; `docs/questions.md`
holds Akusen's answers it comes from. English everywhere on disk.

## Working on it from inside it

Akusen's Floema runs from this checkout (`./install.sh --here`), and Claude
often runs in one of its tabs. The `floema` launcher sets
`GENOMA_NO_RELOAD=1`, so a save here does not reload the windows open; a
genoma older than 0.1.35 ignores it and reloads, and a reload ends every
tab, Claude's own included. Test a change in a window of its own
(`genoma genoma/`, which reloads on a save), or in a worktree.

## graphify

This project has a knowledge graph at graphify-out/ with god nodes, community structure, and cross-file relationships.

Rules:
- When graphify-out/graph.json exists, run `graphify query "<question>"` before your first grep, search or source-file read for a codebase question, and put this rule in every subagent prompt that explores code. Read raw files only for lines the graph or an earlier read already located. Use `graphify path "<A>" "<B>"` for relationships and `graphify explain "<concept>"` for focused concepts. These return a scoped subgraph, usually much smaller than GRAPH_REPORT.md or raw grep output.
- If graphify-out/wiki/index.md exists, use it for broad navigation instead of raw source browsing.
- Read graphify-out/GRAPH_REPORT.md only for broad architecture review or when query/path/explain do not surface enough context.
- After modifying code, run `graphify update .` to keep the graph current (AST-only, no API cost).
- A committed graphify-out/graph.json is rewritten whole on every build, so a large diff to it in a pull request is expected. Do not flag it as churn or suggest skipping the graph rebuild or its hooks.

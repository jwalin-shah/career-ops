// Jwalin Shah — Resume v3
// Content sourced from portfolio evidence: claims.yaml, incidents, benchmarks
// Format: Carlito, single-column, clean typography
// Generated: 2026-07-20
#set page(paper: "us-letter", margin: (top: .3in, bottom: .3in, left: .5in, right: .5in))
#set text(font: "Carlito", size: 9pt, fill: rgb("1a1a1a"))
#set par(leading: 0.5em)
#let muted = rgb("666666")

#let section(title) = {
  v(3pt)
  text(size: 10.5pt, weight: 700, upper(title))
  line(length: 100%, stroke: .4pt)
  v(2.5pt)
}

#let exp-header(col1, col2) = {
  grid(columns: (1fr, auto),
    text(size: 9.5pt, weight: 600, col1),
    align(right, text(size: 8pt, fill: muted, col2)),
  )
}

#let proj-header(col1, col2) = {
  grid(columns: (1fr, auto),
    text(size: 9.5pt, weight: 600, col1),
    align(right, text(size: 8pt, style: "italic", fill: muted, col2)),
  )
}

#let bullet(body) = [#sym.bullet #body #v(1.5pt)]

#align(center)[
  #text(size: 21pt, weight: 700)[JWALIN SHAH]
  #v(1pt)
  #text(size: 8.5pt, fill: muted)[Fremont, CA · (408) 908-9659 · jwalinshah13\@gmail.com · github.com/jwalin-shah · linkedin.com/in/jwalin-shah]
  #v(1.5pt)
  #text(size: 9.5pt, weight: 500)[AI Systems Engineer · Agent Infrastructure · Sandboxing & Verification · Local AI]
]

#section("Professional Experience")

#exp-header("Bridge / Orbit | AI Systems Engineer — Agent Infrastructure", "2026 - Present")
#bullet[Built Bridge, a spawn/verify/deliver pipeline for coding agents with default-deny filesystem sandboxing enforced at the OS layer via macOS Seatbelt profiles. Agents run in isolated git worktrees with declared allowed paths; scope violations fail the attempt and are independently verified in a fresh checkout.]
#bullet[Diagnosed and fixed a gap where scope violations were detected but never blocked — an agent shipped an ~800-line browser-automation rewrite outside its assigned scope. Fixed the gate, then moved the sandbox from permissive to default-deny at the OS layer.]
#bullet[Fixed 6 adapter wrappers (Claude Code, Codex, AGY, Cursor, CUA) that committed bridge's scaffold files into worker PRs; then fixed the fix when it broke inside git worktrees where .git is a gitdir pointer, not a directory.]
#bullet[Discovered 9 distinct failure modes through systematic end-to-end testing across 5 repos. Fixed 6, documented 3 open architecture decisions. Fixed two shell-injection paths surfaced by adversarial review.]

#exp-header("Break the Web / LiveLM | AI Systems Engineer", "Remote · 2026")
#bullet[Built MCP tool-use evaluation harness decomposing reliability into 8 independently measured stages: need recognition, server selection, tool selection, argument validity, retrieval success, evidence use, provenance, and abstention.]
#bullet[Designed explicit abstention model: returns miss when evidence is unavailable rather than manufacturing a plausible answer. Zero abstention failures across all 5 benchmark abstention questions.]
#bullet[Ran 71-question benchmark across 10 families and 3 serving paths. 512 evaluation probes across 3-layer mix: 60% story-generated, 25% adversarial, 15% internal edge cases.]

#exp-header("Skild AI | Data Operations Lead (ML Systems & Reliability)", "San Mateo, CA · Jul 2025 - Nov 2025")
#bullet[Architected data infrastructure across 5 humanoid robotic platforms. Python automation cut collection overhead ~50% and boosted task success ~40%.]
#bullet[Primary operator for 25+ live robot demos during a \$1B Series C — zero-failure under real-world constraints.]

#exp-header("tinyhumansai | Core Open-Source Contributor — OpenHuman", "Remote · Mar 2026 - Present")
#bullet[Owned life_capture / curated_memory in OpenHuman Rust core: on-device personal index ingesting iMessage, Gmail, Calendar, Contacts into an agent-reasoned knowledge base.]

#section("Projects & Research")

#proj-header("Voice Engine — Local Dictation with Measured Model Selection", "Swift, CoreML, ANE, Python")
#bullet[Benchmarked 26 ASR models across 7 audio categories with 560 external evaluation clips. Selected moonshine-tiny (0.2177 WER, 0.05 RTF) over canary-qwen-2.5B (0.2162 WER, 0.73 RTF) — indistinguishable accuracy, 14× faster, runs real-time on device.]
#bullet[Diagnosed CoreML -14 production failure as OS-level regression with 4-float minimal repro, isolating the issue to CoreML's stateful model feature independent of the Moonshine architecture. 348/349 tests pass.]

#proj-header("Mintmux — PTY Multiplexer with Lua Scripting", "Go, Unix Sockets, gopher-lua")
#bullet[11 binaries: server, attach, ctl, send, edit, enforcer, quota, registry, review, route, jsonl-watch. 18 test files with race-detector gates. Concurrency-hardened: TOCTOU race fixes, orphaned pane cleanup, auto-restart with persistent sessions.]

#proj-header("Tensor Logic — Empirical Research & Falsification", "Go, Z2 Tensor Algebra")
#bullet[Reproduced 9 architecture patterns in Z2 tensor logic with real-world OSS provenance (Linux kernel, etcd, ZooKeeper, Kubernetes). All 9 pass exhaustive proof verification. Zero-allocation execution: 255M ops/sec on Apple M5 Pro.]
#bullet[Documented 3 gaps where the linear Z2 approximation breaks: lease pattern admits {held AND requested} which is semantically invalid. Separated mathematical validity from domain validity.]

#section("Technical Skills")

#bullet[Systems & Infrastructure: Agent orchestration, sandboxing (macOS Seatbelt), git worktree lifecycle, PTY multiplexing, Unix sockets, LaunchAgent daemons, race-detector gates, adversarial testing]
#bullet[AI & Evaluation: MCP tool-use evaluation, ASR benchmarking (WER/RTF/latency), retrieval pipelines, abstention models, CoreML/ANE, model selection from measured data, failure-mode classification]
#bullet[Languages & Tools: Go, Swift, Python, Rust, TypeScript, C, CoreML, FastAPI, SQLite, gopher-lua, Typst, Git, GitHub Actions]

#section("Education")

#grid(columns: (1fr, auto),
  text(size: 9.5pt, weight: 600)[University of Texas at Dallas],
  align(right, text(size: 8.5pt, fill: muted)[B.S. Computer Science · GPA: 3.67 · Graduated Dec 2024]),
)
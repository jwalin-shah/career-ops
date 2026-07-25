// Jwalin Shah — Resume v2 (styled after reference)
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
  #text(size: 21pt, weight: 700)[JWALIN]
  #text(size: 21pt, weight: 700)[SHAH]
  #v(1pt)
  #text(size: 8.5pt, fill: muted)[Fremont, CA · (408) 908-9659 · jwalinshah13\@gmail.com · github.com/jwalin-shah · linkedin.com/in/jwalin-shah]
  #v(1.5pt)
  #text(size: 9.5pt, weight: 500)[AI Systems Engineer · Physical AI · Edge Inference · VLMs · Gemma 4]
]

#section("Professional Experience")

#exp-header("Skild AI | Data Operations Lead (ML Systems & Reliability)", "San Mateo, CA · Jul 2025 - Nov 2025")
#bullet[Architected data infrastructure across 5 humanoid robotic platforms. Python automation cut collection overhead ~50% and boosted task success ~40%.]
#bullet[Primary operator for 25+ live robot demos during a \$1B Series C — zero-failure under real-world constraints.]
#bullet[Managed hiring and onboarding for a 30+ operator team; wrote training systems and runbooks scaling deployment across all platforms.]

#exp-header("tinyhumansai | Core Open-Source Contributor — OpenHuman", "Remote · Mar 2026 - Present")
#bullet[Owned life_capture / curated_memory in OpenHuman Rust core: on-device personal index ingesting iMessage, Gmail, Calendar, Contacts into an agent-reasoned knowledge base.]
#bullet[Shipped sequenced delivery (A1-A7): iMessage ingest controller, Composio bridge, CNContactStore resolution, EventKit bridge, chronicle dispatcher + parser, session manager.]

#exp-header("Break the Web / LiveLM | AI Systems Engineer", "Remote · 2026")
#bullet[Designed retrieval and evaluation infra grounding LLMs with real-time knowledge — minimizing token waste, API costs, stale-answer risk.]
#bullet[Developed benchmarks and intent-routing strategies for evidence selection accuracy and fallback behaviors on high-velocity queries.]

#section("Projects & Research")

#proj-header("VoiceEngine Pipeline — C-Level Optimization", "Go / C, SIMD, Zero-Alloc, Orchestrator")
#bullet[Python-to-Go rewrite with C-level optimization: SIMD vectorized paths, zero-allocation hot loops, cache-line-aware structures for real-time audio throughput.]
#bullet[Paired with orchestrator harness: dynamic dispatch, backpressure-aware scheduling, fault-tolerant DAG execution across heterogeneous runtimes.]

#proj-header("GemmaBot — Robot Vision & Multimodal Action Pipeline", "Python, MobileSAM, Gemma 4, LeRobot")
#bullet[Vision pipeline: MobileSAM segmentation, bounding boxes, end-effector tracking + Gemma 4 reasoning for structured action generation.]
#bullet[High-throughput inference via Cerebras/OpenRouter; benchmarked VLM trajectories against LeRobot teleop data to isolate spatial error.]

#proj-header("AGIHouse — Smart Glasses Ambient AI Runtime", "Python, SSE, VAD/ASR, Edge Inference")
#bullet[Low-latency ambient assistant for Even Realities G2 glasses — streams audio to laptop processing over high-throughput connections.]
#bullet[Real-time VAD + ASR extracting structured JSON actions, with verification gates before serving updates back to the lens over SSE.]

#proj-header("Physical Grounding Lab / RoboReplan — RL", "PyTorch, GRPO, RL, Core Python")
#bullet[Tabletop replanning benchmark: physical blockers, hardware failures, deadlines, partial observability.]
#bullet[Evidence-gated action selection via GRPO for short-horizon consequence prediction — driving success from 0% to 78%.]

#section("Technical Skills")

#bullet[Systems & Eval: Tool-augmented LLMs, retrieval pipelines, VLM evaluation, on-device inference, benchmark harnesses, telemetry, failure analysis, RL environments]
#bullet[Languages & Tools: Python, Rust, Go, C, TypeScript, SQL, PyTorch, FastAPI, SQLite, SIMD, Cocoa/Core Foundation, EventKit, CNContactStore]

#section("Education")

#grid(columns: (1fr, auto),
  text(size: 9.5pt, weight: 600)[University of Texas at Dallas],
  align(right, text(size: 8.5pt, fill: muted)[B.S. Computer Science · GPA: 3.67 · Graduated Dec 2024]),
)

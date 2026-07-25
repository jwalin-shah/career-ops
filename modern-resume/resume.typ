// Jwalin Shah — Resume
#set page(paper: "us-letter", margin: (top: .3in, bottom: .3in, left: .55in, right: .55in))
#set text(font: ("Inter", "Helvetica Neue"), size: 9pt, fill: rgb("1a1a1a"))
#set par(leading: 0.5em)
#let muted = rgb("666666")

#let section(title) = { v(2pt); text(size: 11pt, weight: 700, upper(title)); line(length: 100%, stroke: .4pt); v(2pt) }
#let bullet(body) = [-- #body #v(1.5pt)]
#let exp(c1, c2) = { v(1pt); grid(columns: (1fr, auto), text(size: 10.5pt, weight: 600, c1), align(right, text(size: 8.5pt, fill: muted, c2))) }
#let proj(c1, c2) = { v(1pt); grid(columns: (1fr, auto), text(size: 10.5pt, weight: 600, c1), align(right, text(size: 8.5pt, style: "italic", fill: muted, c2))) }

#align(center)[
  #text(size: 21pt, weight: 700)[JWALIN SHAH]
  #v(1pt)
  #text(size: 10pt, fill: muted)[AI Systems Engineer · Physical AI · Edge Inference · VLMs · Gemma 4]
  #v(.5pt)
  #text(size: 8.5pt, fill: muted)[Fremont, CA · (408) 908-9659 · jwalinshah13\@gmail.com · github.com/jwalin-shah · linkedin.com/in/jwalin-shah]
]

#section("Experience")
#exp("Data Operations Lead (ML Systems & Reliability) | Skild AI", "San Mateo, CA | Jul 2025 - Nov 2025")
#bullet[Architected data infrastructure across 5 humanoid robotic platforms. Python automation cut collection overhead ~50%, boosted task success ~40%.]
#bullet[Primary operator for 25+ live robot demos during a \$1B Series C round — zero-failure under real-world constraints.]
#bullet[Managed hiring and onboarding for a 30+ operator team; wrote training systems and runbooks scaling fleet deployment.]

#exp("Core Open-Source Contributor | OpenHuman (tinyhumansai)", "Remote | Mar 2026 - Present")
#bullet[Owned life_capture / curated_memory in OpenHuman Rust core — on-device index ingesting iMessage, Gmail, Calendar, Contacts into agent-reasoned knowledge.]
#bullet[Shipped production components (A1-A7): iMessage ingest, Composio bridge, CNContactStore, EventKit, chronicle dispatcher, session manager.]

#exp("AI Systems Engineer | Break the Web / LiveLM", "Remote | 2026")
#bullet[Designed retrieval and evaluation infrastructure grounding LLMs with real-time knowledge — minimizing token waste, API costs, stale-answer risk.]
#bullet[Developed benchmarks and intent-routing strategies for evidence selection accuracy and fallback behaviors on high-velocity queries.]

#section("Selected Projects & Research")
#proj("VoiceEngine Pipeline — C-Level Systems Optimization", "Go / C, SIMD, Zero-Alloc, Orchestrator")
#bullet[Python-to-Go rewrite with C-level optimization: SIMD vectorized paths, zero-allocation hot loops, cache-line-aware structures for real-time audio.]
#bullet[Paired with orchestrator harness: dynamic dispatch, backpressure-aware scheduling, fault-tolerant DAG execution across heterogeneous runtimes.]

#proj("GemmaBot — Robot Vision & Multimodal Action Pipeline", "Python, MobileSAM, Gemma 4, LeRobot")
#bullet[Vision pipeline: MobileSAM segmentation, bounding boxes, end-effector tracking + Gemma 4 reasoning for structured action generation.]
#bullet[Inference via Cerebras/OpenRouter; benchmarked VLM trajectories against LeRobot teleop data to isolate spatial error.]

#proj("AGIHouse — Smart Glasses Ambient AI Runtime", "Python, SSE, VAD/ASR, Edge Inference")
#bullet[Low-latency ambient assistant for Even Realities G2 glasses — streams audio to laptop processing over high-throughput connections.]
#bullet[Real-time VAD + ASR extracting structured JSON actions, with verification gates before serving updates back to the lens over SSE.]

#proj("Physical Grounding Lab / RoboReplan — RL", "PyTorch, GRPO, RL, Core Python")
#bullet[Tabletop physical replanning benchmark: blockers, hardware failures, deadlines, partial observability.]
#bullet[Evidence-gated action selection via GRPO — driving success from 0% to 78%.]

#section("Education")
#grid(columns: (1fr, auto), text(size: 10.5pt, weight: 600)[University of Texas at Dallas], align(right, text(size: 9pt, fill: muted)[B.S. Computer Science · GPA: 3.67 · Graduated Dec 2024]))

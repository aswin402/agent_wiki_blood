<!-- Improved compatibility of back to top link: See: https://github.com/othneildrew/Best-README-Template/pull/73 -->
<a id="readme-top"></a>

<!-- PROJECT SHIELDS -->
[![Contributors][contributors-shield]][contributors-url]
[![Forks][forks-shield]][forks-url]
[![Stargazers][stars-shield]][stars-url]
[![Issues][issues-shield]][issues-url]
[![MIT License][license-shield]][license-url]
[![CI][ci-shield]][ci-url]
[![Version][version-shield]][changelog-url]

<!-- PROJECT HERO -->
<br />
<div align="center">
  <h1 align="center">🧠 AgentWiki Blood</h1>

  <p align="center">
    <strong>A pure-<code>std</code>, zero-dependency, AVX-512 VNNI cognitive hypergraph memory engine for AI agents — written natively in Blood.</strong>
    <br />
    <em>2×–111× faster than Rust across retrieval, vector ANN, dream consolidation, VFS, and warm daemon IPC — with perfect Track-1 MRR/NDCG (1.000), 1 alloc/query up to 100K nodes, and 4.7× less code.</em>
    <br />
    <br />
    <a href="https://github.com/aswin402/agent_wiki_blood/blob/main/CHANGELOG.md"><strong>Explore the Changelog »</strong></a>
    <br />
    <br />
    <a href="#benchmarks-vs-agent_wiki_rs">View Benchmarks</a>
    &middot;
    <a href="https://github.com/aswin402/agent_wiki_blood/issues/new?labels=bug">Report Bug</a>
    &middot;
    <a href="https://github.com/aswin402/agent_wiki_blood/issues/new?labels=enhancement">Request Feature</a>
  </p>
</div>

<!-- TABLE OF CONTENTS -->
<details>
  <summary>Table of Contents</summary>
  <ol>
    <li>
      <a href="#about-the-project">About The Project</a>
      <ul>
        <li><a href="#benchmarks-vs-agent_wiki_rs">Benchmarks vs agent_wiki_rs</a></li>
        <li><a href="#key-capabilities">Key Capabilities</a></li>
        <li><a href="#built-with">Built With</a></li>
      </ul>
    </li>
    <li>
      <a href="#getting-started">Getting Started</a>
      <ul>
        <li><a href="#prerequisites">Prerequisites</a></li>
        <li><a href="#installation">Installation</a></li>
        <li><a href="#pgo--full-lto-build">PGO + Full-LTO Build</a></li>
      </ul>
    </li>
    <li><a href="#usage">Usage</a></li>
    <li><a href="#architecture">Architecture</a></li>
    <li><a href="#roadmap">Roadmap</a></li>
    <li><a href="#contributing">Contributing</a></li>
    <li><a href="#license">License</a></li>
    <li><a href="#contact">Contact</a></li>
    <li><a href="#acknowledgments">Acknowledgments</a></li>
  </ol>
</details>

<!-- ABOUT THE PROJECT -->
## About The Project

**AgentWiki Blood** (`v0.2.0`) is a ground-up native **Blood (`v0.0.24`)** implementation of [`agent_wiki_rs`](https://github.com/aswin402/agent_wiki_rs): a single-binary (`2.4 MB`), zero-dependency, self-improving cognitive memory engine built for autonomous coding and research agents.

Instead of relying on flat vector stores or external databases, AgentWiki Blood unifies:
- **Dense `O(1)` Slot-Indexed N-ary Hypergraphs** with bi-temporal validity (all 13 Allen interval relations), Jøsang Subjective Logic epistemic opinions, and AGM belief revision.
- **Single-Allocation (`@budget(max_heap_allocs: 1)`) 5-Stage Cognitive-Spectral Retrieval** scaling to **100,000+ nodes** (`2.55 ms` p50, **`1` alloc/q**!) — combining zero-allocation `lookup_bytes` galloping Block-Max WAND BM25+, AVX2 FMA `ColBERT MaxSim`, L2-resident flat-CSR Conjunctive Heat Kernel Diffusion, ACT-R memory activation, and non-stationary Page-Hinkley routing bandits.
- **Hardware AVX-512 VNNI (`VPDPBUSD`) & Multi-Core `PoolTasks` Vector ANN** (`Int8` HNSW @ **`18 µs`**, split-half `RaBitQ-4bit` HNSW @ **`18 µs`**, multi-core parallel batch **`3.46×` speedup**, `TurboQuant` 2/4-bit + QJL, and `LEANN` CSR >90% storage-pruned recomputation).
- **Daily-Driver Live Servers & Zero-Copy Runtime**: Live TCP Streamable HTTP/1.1 + SSE MCP server (`http-mcp`) with CSRF/Origin guards, streaming line-by-line Stdio MCP server (`mcp`) + ready-to-paste `mcp-config`, live `Content-Length` framed Wiki LSP 3.17 server (`lsp`), real-time polling watcher loop (`watch`) with `AgentShield`, live TCP `llama.cpp` `/embedding` batched client (7 asymmetric presets + MRL + `Julia-1`), `0600` Unix-domain-socket warm daemon (**`7 µs`** search round-trip), OS-native linear `Fs.Lock`, adaptive zero-copy OS `mmap` for `AWBN v2` & `.rq4` v3, FNV-1a WAL, `.awslab` cold body dehydration (**`99.7%`** RAM cut), and RFC 8032 Ed25519 + RFC 6962 SHA-256 Merkle governance.

All in **23,064 lines of pure-`std` Blood** (~4.7× leaner than the ~108K-line Rust codebase) with **zero `blood lint` warnings**, **52/52 release tests passing** (including `@budget(max_heap_allocs: 1)` & live TCP socket tests), and **6 correctness/security bugs fixed** over `agent_wiki_rs`.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

---

### Benchmarks vs `agent_wiki_rs`

Measured head-to-head on the **same AMD Zen 4 (`x86-64-v3` + AVX-512 VNNI) machine** comparing `agent_wiki_blood` (`BLOOD_CPU=native --release --opt 3 --lto full` + PGO) against `agent_wiki_rs` (`cargo build --release`):

#### Retrieval Accuracy, Compression & Safety
| Track | `agent_wiki_blood` (`v0.2.0`) | `agent_wiki_rs` (`v0.26.0`) | Advantage |
|---|---:|---:|---|
| **Track 1 — Multi-Hop / N-ary / Forward** | **MRR `1.000` · NDCG@10 `1.000`** · R@5 100.0% · 3-Hop 100.0% | MRR `0.944` · NDCG@10 `0.953` · R@5 100.0% · 3-Hop 100.0% | **`+0.056` MRR / `+0.047` NDCG@10 (Perfect 1.000!)** |
| **Track 2 — Bi-Temporal & Conflict F1** | Cur 100% · StaleSupp 100% · Hist 100% · F1 `1.000` | Cur 100% · StaleSupp 100% · Hist 100% · F1 `1.000` | Exact 100% parity |
| **Track 3 — Submodular Packing** | AspectCov 100.0% · Redund `0.000` · Asp/100t `2.372` | AspectCov 100.0% · Redund `0.000` · Asp/100t `2.377` | Full coverage, zero redundancy |
| **Track 4 — Non-Stationary Bandits** | SuccAll 88.3% · PostDrift 85.0% · Regret `5.62` | SuccAll 88.3% · PostDrift 85.0% · Regret `5.62` | Exact parity |
| **Track 5 — Dream & Pareto Gate** | HeldOut `1.000→1.000` · Dups 19 · Pruned 2/2 · Rej 1/1 | HeldOut `1.000→1.000` · Dups 19 · Pruned 2/2 · Rej 1/1 | Exact parity |
| **Track 7 — Transcripts / Synonyms / OOD** | Temp 100% · SynR@3 100% · CrossHop 100% · Abstain 100% | Temp 100% · SynR@3 100% · CrossHop 100% · Abstain 100% | Exact 100% parity |
| **Track 17 — `SmartCrusher` + CCR** | **97.2%** log savings · 1/1 buried anomaly · exact CCR | 94.2% log savings · 1/1 buried anomaly · exact CCR | **+3.0pp tighter** |
| **Track 20 — External Evals** | LoCoMo 100% · LongMemEval 100% · SWE-bench Loc 100% | LoCoMo 100% · LongMemEval 100% · SWE-bench Loc 100% | Exact 100% parity |
| **Track 27 — `RaBitQ-4bit` Compression** | **`7.11×` vs FP32** (100% Recall@10) | `5.57×` vs FP32 (100% Recall@10) | **27.6% tighter RAM** |
| **Track 46 — `xMemory` Decoupling** | **`82.8%` token savings** | `76.4%` token savings | **+6.4pp tighter** |
| **Track 49 — `.awslab` Cold Body Slab** | **`99.7%` RAM cut** (`hydrate=true`) | `98.8%` RAM cut (`hydrate=true`) | **+0.9pp more RAM freed** |

#### Scale, Multi-Core & Subsystem Latency
| Benchmark | `agent_wiki_blood` (`v0.2.0`) | `agent_wiki_rs` (`v0.26.0`) | Speedup |
|---|---:|---:|---:|
| **Search p50 / p95 (`500` nodes)** | **`234 / 294 µs`** (`7` allocs/q) | `789 / 1009 µs` | **3.37× / 3.43×** |
| **Search p50 / p95 (`2,000` nodes)** | **`318 / 462 µs`** (`4` allocs/q) | `1016 / 2368 µs` | **3.19× / 5.13×** |
| **Search p50 / p95 (`5,000` nodes)** | **`506 / 644 µs`** (**`1` alloc/q!**) | `1308 / 1831 µs` | **2.58× / 2.84×** |
| **Search p50 / p95 (`10,000` nodes)** | **`579 / 1,037 µs`** (**`1` alloc/q!**) | `1364 / 2352 µs` | **2.36× / 2.27×** |
| **Search p50 / p95 (`25,000` nodes)** | **`592 / 736 µs`** (**`1` alloc/q**; Pack **`705 µs`**) | `1200 µs` | **2.03×** |
| **Search p50 / p95 (`100,000` nodes)** | **`2,549 / 4,383 µs`** (**`1` alloc/q**; Pack **`2,751 µs`**) | *n/a* | **2.55 ms @ 100K nodes!** |
| **Context Pack p50 (`10,000` nodes)** | **`692 µs`** | `2363 µs` | **3.41×** |
| **Dream Consolidation (`500 / 2K / 5K / 10K`)** | **`1.37 / 3.60 / 12.18 / 25.00 ms`** | `3.33 / 20.78 / 41.15 / 80.14 ms` | **2.43× / 5.77× / 3.38× / 3.21×** |
| **Workspace Sync (Cold / Incr Skip)** | **`0.53 ms / 0.42 ms`** (parallel `>=16` files) | `1.56 ms / 1.59 ms` | **2.94× / 3.79×** |
| **2.5K Snapshot Load (mmap) / WAL Append** | **`3,950 µs` (AWBN v2) / `60 µs`** | `26,217 µs` (JSON) / `325 µs` | **6.64× / 5.42×** |
| **Polling File Watcher No-Op Tick** | **`0.11 ms`** (`106 µs`) | `0.15 ms` | **1.36×** |
| **`wiki://` Bloom-2048 VFS (2K Deep-4)** | **Cold `2.07 ms` · Warm `48.23 µs`** | Cold `9.69 ms` · Warm `381.8 µs` | **4.68× / 7.92×** |
| **Session Search (`1,000` Episodes)** | **`0.30 µs`** | `2.00 µs` | **6.67×** |
| **Int8 HNSW (`5K × 64d`, 100% R@10)** | **`18 µs` p50** (Exact VNNI **`53 µs`**) | `31.0 µs` | **1.72×** |
| **RaBitQ-4bit HNSW (`2.5K × 128d`, 100% R@10)** | **`18 µs` p50** (`7.11×` RAM) | `44.0 µs` (`5.57×` RAM) | **2.44×** |
| **Track 51 — Multi-Core `PoolTasks` RaBitQ (128q)** | **`769 µs`** (`6.0 µs`/q, 100% parity) | `2,664 µs` (1-core Blood) | **3.46× multi-core** |
| **Incremental 1-Node Lexical Sync** | **`6 µs`** | `19 µs` | **3.17×** |
| **Static HTML Atlas Render** | **`0.04 ms`** | `0.85 ms` | **21.2×** |
| **Standing `MentalModel` O(1) `CARA`** | **`59 ns` (`0.06 µs`)** | `2.0 µs` | **33.9×** |
| **`QAnything` FAQ Direct-Hit Cache** | **`0.23 µs`** | `25.6 µs` | **111.3×** |
| **Warm Local Daemon Round-Trip** | **`7 µs` SEARCH (`6 µs` PING, Unix socket)** | `46.9 µs` (TCP loopback) | **6.70×** |

<p align="right">(<a href="#readme-top">back to top</a>)</p>

---

### Key Capabilities

- **Cognitive Hypergraph & Belief Revision**: Dense `O(1)` slot store, n-ary hyperedges, Allen-13 bi-temporal intervals, Jøsang Subjective Logic fusion, AGM supersession cascades, Git-style CoW branches + 3-way semantic merge, and unified ACL + `TeamRegistry` RBAC.
- **Hardware SIMD Vector & Sparse IR**: Single-instruction 64d AVX-512 VNNI `Int8` HNSW, 5-instruction split-half `RaBitQ-4bit` HNSW, `TurboQuant` 2/4-bit + QJL with native bitmask pre-filtering, `LEANN` CSR >90% storage-pruned index, AVX2 FMA `ColBERT MaxSim`, and `64`-doc `Block-Max WAND`.
- **Graph Analytics & Reasoning**: CHK immediate dominators, iterative Tarjan SCC/SPOF/bridges, bidirectional Dijkstra, VF2 typed subgraph motif matcher, semi-naive Datalog with proof trees, 2-phase Louvain modularity with delta updates, Allen-13 causal chain pruning, Steiner-tree SQL join planning, and 40-step `AMA-Bench` trajectory tracing.
- **Frontier RAG & Context Optimization**: Multi-resolution CELF submodular knapsack packing, `CacheAligner` + `LongContextReorder`, Headroom `SmartCrusher` + lossless `CCR`, Bloom-2048 `wiki://` VFS, `PageIndex v2` + `PageIndexForest`, Local/Global/DRIFT/Lazy `GraphRAG`, PCST/PathRAG, 3-pass `DeepResearch`, `HippoRAG 2`, and `ReWOO` strict citation verification.
- **Security, Self-Improvement & Runtime**: Native RFC 8032 Ed25519 + RFC 6962 SHA-256 Merkle (`Signet`), `AgentShield` (including `README.md`), `TAME` + Anti-Over-Consolidation + Surprise gating, exact log-space `McNemar`, `AWBN` v2 snapshots, FNV-1a WAL, `.awslab` cold slab, linear `Fs.Lock`, `MarkItDown` RFC-1951 DEFLATE ZIP extraction, JSON-RPC 2.0 MCP server (`Core` 12 tools + `wiki_pipe`), and warm Unix-socket daemon.

### Built With

* [![Blood][Blood-badge]][Blood-url]
* [![AVX-512 VNNI][SIMD-badge]][SIMD-url]
* [![LLVM LTO + PGO][LLVM-badge]][LLVM-url]
* [![MCP JSON-RPC 2.0][MCP-badge]][MCP-url]
* [![Zero Dependencies][ZeroDeps-badge]][ZeroDeps-url]

<p align="right">(<a href="#readme-top">back to top</a>)</p>

---

<!-- GETTING STARTED -->
## Getting Started

### Prerequisites

* **Blood toolchain (`v0.0.24+`)** and **Clang 16+** (`$BLOOD_CC`) on Linux (`x86-64-v3` / `arm64`) or macOS 15+ (`arm64`):
  ```sh
  blood --version
  ```
* *(Optional, for Profile-Guided Optimization)* `llvm-profdata` (`llvm-profdata-21` or `llvm-profdata-18`)

<a id="installation"></a>
### Quick Install & One-Command MCP Setup (Linux x86-64 / Source Fallback)

Install the prebuilt standalone binary (`SHA-256` verified) into `~/.local/bin/agent_wiki_blood` in one command:

```sh
curl -fsSL https://raw.githubusercontent.com/aswin402/agent_wiki_blood/main/install.sh | sh
```

Or install **and automatically wire your MCP clients** + index your current repo in one shot:

```sh
# Claude Code
curl -fsSL https://raw.githubusercontent.com/aswin402/agent_wiki_blood/main/install.sh | sh -s -- --mcp claude --sync .

# Cursor
curl -fsSL https://raw.githubusercontent.com/aswin402/agent_wiki_blood/main/install.sh | sh -s -- --mcp cursor --sync .

# OpenCode / Windsurf / VS Code / Auto-detect all installed clients
curl -fsSL https://raw.githubusercontent.com/aswin402/agent_wiki_blood/main/install.sh | sh -s -- --mcp all --sync .
```

> **macOS / ARM64 or host-native AVX-512 build:** pass `--from-source` (auto-detected if Blood is installed). Supports `--dir <BIN_DIR>`, `--db <WIKI_PATH>`, `--version <TAG>`, and `--dry-run`.

### Building From Source

1. Clone the repository:
   ```sh
   git clone https://github.com/aswin402/agent_wiki_blood.git
   cd agent_wiki_blood
   ```
2. Typecheck, lint, and run all 52 native release tests:
   ```sh
   blood check --all-errors
   blood lint
   blood test --release
   ```
3. Build an optimized native binary:
   ```sh
   BLOOD_CPU=native blood build --release --opt 3 --lto full -o target/agent_wiki_blood
   ```

### PGO + Full-LTO Build

For maximum throughput on your host CPU:
```sh
mkdir -p /tmp/aw_pgo
BLOOD_CPU=native blood build --release --opt 3 --lto thin --pgo=generate=/tmp/aw_pgo -o target/agent_wiki_pgo_gen
./target/agent_wiki_pgo_gen bench > /dev/null
llvm-profdata-21 merge -o /tmp/aw_pgo/merged.profdata /tmp/aw_pgo/*.profraw
BLOOD_CPU=native blood build --release --opt 3 --lto full --pgo=use=/tmp/aw_pgo/merged.profdata -o target/agent_wiki_blood
rm -rf /tmp/aw_pgo target/agent_wiki_pgo_gen
```

<p align="right">(<a href="#readme-top">back to top</a>)</p>

---

<!-- USAGE EXAMPLES -->
## Usage

### CLI Commands

```sh
# Run the complete head-to-head benchmark suite (Tracks 1–51, up to 100K nodes)
./target/agent_wiki_blood bench

# Incrementally sync a workspace (multi-core parallel >=16 files)
./target/agent_wiki_blood sync . wiki.awbin

# Run offline Dream consolidation (dedup, prune, community synthesis, workflows)
./target/agent_wiki_blood dream wiki.awbin

# Inspect store statistics
./target/agent_wiki_blood stats wiki.awbin

# Run 5-stage cognitive-spectral search
./target/agent_wiki_blood search wiki.awbin "hypergraph ppr diffusion"

# Submodular token-budgeted context packing (e.g., 600 tokens)
./target/agent_wiki_blood pack wiki.awbin 600 "wal checkpoint recovery"

# Run multi-check wiki & AgentShield security lint
./target/agent_wiki_blood lint wiki.awbin

# Print ready-to-paste MCP client JSON config (Claude Code / Cursor / Antigravity)
./target/agent_wiki_blood mcp-config wiki.awbin

# Launch the streaming JSON-RPC 2.0 Stdio MCP server (Core 12-tool profile)
./target/agent_wiki_blood mcp wiki.awbin

# Launch the live loopback Streamable HTTP/1.1 + SSE MCP server (default port 8787)
./target/agent_wiki_blood http-mcp wiki.awbin 8787

# Watch a directory in real time with AgentShield protection + atomic AWBN v2 saves
./target/agent_wiki_blood watch . wiki.awbin 500

# Launch the Content-Length framed Wiki LSP 3.17 server over stdio
./target/agent_wiki_blood lsp wiki.awbin

# Launch the 0600-permissioned warm Unix-domain-socket daemon
./target/agent_wiki_blood daemon wiki.awbin /tmp/agent_wiki.sock

# Export portable JSON v15, Letta .af Agent File, or Graphviz DOT
./target/agent_wiki_blood export-json wiki.awbin
./target/agent_wiki_blood export-af wiki.awbin
./target/agent_wiki_blood export-dot wiki.awbin
```

### Native Blood API Example

```blood
let wiki = agent_wiki.AgentWiki.new()
let now = agent_wiki.model.Timestamp.new(1000)

let _ = wiki.retain(
    agent_wiki.model.NodeDraft.new(
        .Fact,
        "Database Engine",
        "Production backend uses postgres16 with WAL archiving.",
        now,
    )
    .with_tags(["backend", "postgres"])
    .with_trust(.VerifiedTest, 0.98)
    .with_claim(agent_wiki.model.ClaimKey.new("backend", "database", "prod", "postgres16")),
)?

let pkt = wiki.pack(
    agent_wiki.retrieval.QueryRequest.current("backend database engine", now),
    agent_wiki.retrieval.PackerConfig.with_budget(400),
)
```

<p align="right">(<a href="#readme-top">back to top</a>)</p>

---

## Architecture

```text
agent_wiki_blood/
├── package.blood                 # Package manifest (v0.2.0, zero external deps)
├── blood-lint.json               # Zero-warning lint configuration
├── .github/workflows/ci.yml      # GitHub Actions CI + tag release pipeline
├── main.blood                    # Entrypoint providing std.sys.Host + std.tasks.PoolTasks
└── src/
    ├── wiki.blood                # High-level AgentWiki facade (+ parallel sync/dream)
    ├── cli.blood                 # Daily-driver CLI (bench/sync/dream/search/pack/lint/stats/mcp/http-mcp/watch/lsp/daemon/mcp-config/export-*)
    ├── error.blood               # Unified WikiError
    ├── model/                    # IDs, Allen-13 temporal, Jøsang opinions, spatial, nodes, edges, ontology, blocks, teams
    ├── graph/                    # Dense O(1) store, AGM belief revision, topology, co-access, ER, algo, communities, branch, causal, stack_graph
    ├── retrieval/                # Tokenizer, Block-Max WAND lexical, AVX2 MaxSim, flat-CSR PPR, CELF packer, cognitive,
    │                             # AVX-512 VNNI Int8 HNSW, multi-core RaBitQ-4bit, TurboQuant, LEANN, Bloom VFS, query cache,
    │                             # SmartCrusher+CCR, auto-router, PageIndex v2, GraphRAG/PCST/DeepResearch/ReWOO/FAQ, SessionSearch, live llama.cpp TCP client
    ├── ingest/                   # Temporal anchor, transcript extractor, Markdown & polyglot code parsers, parallel incremental sync
    ├── evolve/                   # Privacy redaction, feedback bandits, MDL workflow miner, parallel dream/LPA, Pareto gate, Ed25519 safety/lint, eval_suite
    ├── io/                       # Zero-copy mmap AWBN v2 snapshots, FNV-1a WAL, .awslab cold slab, Fs.Lock, Unix daemon,
    │                             # JSON v15 / OKF v0.3 / MarkItDown DEFLATE / Mermaid / Static HTML, streaming Stdio & TCP HTTP/SSE MCP, Wiki LSP 3.17, Watch loop, Interop
    └── bench/                    # Benchmark datasets & 51-track comparative benchmark runner (up to 100K nodes)
```

<p align="right">(<a href="#readme-top">back to top</a>)</p>

---

<!-- ROADMAP -->
## Roadmap

- [x] **v0.0.1 — Native Blood Core + Frontier Dominance**
- [x] **v0.1.0 — Full 50-Track Parity & Single-Allocation Search (`@budget(max_heap_allocs: 1)`)**
  - [x] Streamable HTTP/1.1 + SSE MCP server with CSRF/Origin/SSRF guards
  - [x] All 7 asymmetric `llama.cpp` embedding presets + MRL + `Julia-1` System-1 reranker
  - [x] Real-time polling workspace watcher (`0.06 ms` no-op tick) & Wiki LSP 3.17 server
  - [x] `ast-grep` CST metavariable matcher + auto-fix, incremental Stack Graphs, Graphviz DOT
  - [x] Portable `.af`, Git `MemFS`, `MemCube` ACL/TTL/tamper, `DOX` contracts, 6-harness `Skill_Seekers`, `Ragas`, `SkillOpt` Tabu, `ACE`, `xMemory`, `MeMo`, `Memorilla`, `LoCoMo`/`LongMemEval`/`SWE-bench`
  - [x] Hard `@budget(max_heap_allocs: 1)` 5-stage search guard & 50/50 release tests
- [x] **v0.2.0 — Daily-Driver Servers, Multi-Core `PoolTasks`, Zero-Copy `mmap`, 100K Scale & `MRR = 1.000`**
  - [x] Live TCP Streamable HTTP/1.1 + SSE MCP server (`http-mcp`), live `Content-Length` Wiki LSP 3.17 (`lsp`), streaming Stdio MCP (`mcp`), live `watch` loop, `dream` & `mcp-config` CLI
  - [x] Real live TCP `llama.cpp` `/embedding` batched client with SSRF guard, MRL & offline fallback
  - [x] Multi-core `std.tasks.PoolTasks` parallelism (RaBitQ batch `3.46×`, parallel `sync_dir`, parallel `dream`)
  - [x] Adaptive zero-copy OS `mmap` for `AWBN v2` & `.rq4` v3 binary loading
  - [x] Perfect Track-1 `MRR = 1.000` / `NDCG@10 = 1.000` + 100,000-node scale tier (`2.55 ms` p50, `1` alloc/q)
  - [x] Zero-warning `blood lint` gate, 52/52 release tests & GitHub Actions CI + automated releases
- [ ] **v0.3.0 — Interactive Terminal Explorer (TUI) & Cross-Platform Release Matrix (macOS arm64 / Linux arm64)**

See the [open issues][issues-url] for a full list of proposed features and known issues.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

---

<!-- CONTRIBUTING -->
## Contributing

Contributions are what make the open source community such an amazing place to learn, inspire, and create. Any contributions you make are **greatly appreciated**.

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'feat: add AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

Please verify `blood check --all-errors`, `blood lint`, and `blood test --release` pass before opening a PR.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

### Top contributors:

<a href="https://github.com/aswin402/agent_wiki_blood/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=aswin402/agent_wiki_blood" alt="contrib.rocks image" />
</a>

---

<!-- LICENSE -->
## License

Distributed under the **MIT License**. See [`LICENSE`](LICENSE) for more information.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

---

<!-- CONTACT -->
## Contact

Aswin — [@aswin402](https://github.com/aswin402)

Project Link: [https://github.com/aswin402/agent_wiki_blood](https://github.com/aswin402/agent_wiki_blood)

<p align="right">(<a href="#readme-top">back to top</a>)</p>

---

<!-- ACKNOWLEDGMENTS -->
## Acknowledgments

* [`agent_wiki_rs`](https://github.com/aswin402/agent_wiki_rs) — Original pure-`std` Rust architecture and 50-track benchmark suite that inspired this native Blood re-engineering.
* [Blood Programming Language](https://github.com/anomalyco/blood) — Zero-RC linear ownership, algebraic effects, and first-class SIMD intrinsics.
* Research foundations: Jøsang Subjective Logic, ACT-R Cognitive Architecture, Malkov & Yashunin HNSW, RaBitQ, TurboQuant, LEANN, ColBERT MaxSim, Block-Max WAND, HippoRAG 2, and Allen's Interval Algebra.
* [Best-README-Template](https://github.com/othneildrew/Best-README-Template) — Clean README structure and badge layout.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- MARKDOWN LINKS & IMAGES -->
[contributors-shield]: https://img.shields.io/github/contributors/aswin402/agent_wiki_blood.svg?style=for-the-badge
[contributors-url]: https://github.com/aswin402/agent_wiki_blood/graphs/contributors
[forks-shield]: https://img.shields.io/github/forks/aswin402/agent_wiki_blood.svg?style=for-the-badge
[forks-url]: https://github.com/aswin402/agent_wiki_blood/network/members
[stars-shield]: https://img.shields.io/github/stars/aswin402/agent_wiki_blood.svg?style=for-the-badge
[stars-url]: https://github.com/aswin402/agent_wiki_blood/stargazers
[issues-shield]: https://img.shields.io/github/issues/aswin402/agent_wiki_blood.svg?style=for-the-badge
[issues-url]: https://github.com/aswin402/agent_wiki_blood/issues
[license-shield]: https://img.shields.io/github/license/aswin402/agent_wiki_blood.svg?style=for-the-badge
[license-url]: https://github.com/aswin402/agent_wiki_blood/blob/main/LICENSE
[ci-shield]: https://github.com/aswin402/agent_wiki_blood/actions/workflows/ci.yml/badge.svg
[ci-url]: https://github.com/aswin402/agent_wiki_blood/actions/workflows/ci.yml
[version-shield]: https://img.shields.io/badge/version-0.2.0-crimson?style=for-the-badge
[changelog-url]: https://github.com/aswin402/agent_wiki_blood/blob/main/CHANGELOG.md
[Blood-badge]: https://img.shields.io/badge/Blood-v0.0.24-9B1B30?style=for-the-badge
[Blood-url]: https://github.com/anomalyco/blood
[SIMD-badge]: https://img.shields.io/badge/SIMD-AVX--512%20VNNI%20%2F%20AVX2-0071C5?style=for-the-badge
[SIMD-url]: https://github.com/aswin402/agent_wiki_blood/blob/main/src/retrieval/vector_index.blood
[LLVM-badge]: https://img.shields.io/badge/LLVM-Full%20LTO%20%2B%20PGO-262D3A?style=for-the-badge&logo=llvm&logoColor=white
[LLVM-url]: https://llvm.org/
[MCP-badge]: https://img.shields.io/badge/MCP-JSON--RPC%202.0-111827?style=for-the-badge
[MCP-url]: https://modelcontextprotocol.io/
[ZeroDeps-badge]: https://img.shields.io/badge/Dependencies-0%20(Pure%20std)-16A34A?style=for-the-badge
[ZeroDeps-url]: https://github.com/aswin402/agent_wiki_blood/blob/main/package.blood

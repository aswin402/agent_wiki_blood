<!-- Improved compatibility of back to top link: See: https://github.com/othneildrew/Best-README-Template/pull/73 -->
<a id="readme-top"></a>

<!-- PROJECT SHIELDS -->
[![Contributors][contributors-shield]][contributors-url]
[![Forks][forks-shield]][forks-url]
[![Stargazers][stars-shield]][stars-url]
[![Issues][issues-shield]][issues-url]
[![MIT License][license-shield]][license-url]
[![Version][version-shield]][changelog-url]

<!-- PROJECT HERO -->
<br />
<div align="center">
  <h1 align="center">🧠 AgentWiki Blood</h1>

  <p align="center">
    <strong>A pure-<code>std</code>, zero-dependency, AVX-512 VNNI cognitive hypergraph memory engine for AI agents — written natively in Blood.</strong>
    <br />
    <em>2×–94× faster than Rust across retrieval, vector ANN, dream consolidation, VFS, and warm daemon IPC — with higher multi-hop MRR and 5× less code.</em>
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

**AgentWiki Blood** (`v0.1.0`) is a ground-up native **Blood (`v0.0.24`)** implementation of [`agent_wiki_rs`](https://github.com/aswin402/agent_wiki_rs): a single-binary, zero-dependency, self-improving cognitive memory engine built for autonomous coding and research agents.

Instead of relying on flat vector stores or external databases, AgentWiki Blood unifies:
- **Dense `O(1)` Slot-Indexed N-ary Hypergraphs** with bi-temporal validity (all 13 Allen interval relations), Jøsang Subjective Logic epistemic opinions, and AGM belief revision.
- **Single-Allocation (`@budget(max_heap_allocs: 1)`) 5-Stage Cognitive-Spectral Retrieval** combining zero-allocation `lookup_bytes` galloping Block-Max WAND BM25+, AVX2 FMA `ColBERT MaxSim`, L2-resident flat-CSR Conjunctive Heat Kernel Diffusion, ACT-R memory activation, and non-stationary Page-Hinkley routing bandits.
- **Hardware AVX-512 VNNI (`VPDPBUSD`) Vector ANN** (`Int8` HNSW @ **`17 µs`**, split-half `RaBitQ-4bit` HNSW @ **`17 µs`**, `TurboQuant` 2/4-bit + QJL, and `LEANN` CSR >90% storage-pruned recomputation).
- **Full 50-Track Production Runtime & Interop**: OS-native linear `Fs.Lock`, `0600` Unix-domain-socket warm daemon (**`8 µs`** search round-trip), JSON-RPC 2.0 Stdio & Streamable HTTP/SSE MCP server (`Core` 12-tool profile + CSRF/SSRF guards + `wiki_pipe`), `llama.cpp` 7-preset asymmetric embeddings + MRL + `Julia-1` rerank, real-time polling watcher (**`0.06 ms`** no-op tick), Wiki LSP 3.17 server, `ast-grep` CST + Stack Graphs, `.af` / `MemFS` / `MemCube` / `DOX` / `OKF v0.3`, `AWBN` v2 snapshots, FNV-1a WAL, `.awslab` cold body dehydration (**`99.7%`** RAM cut), and RFC 8032 Ed25519 + RFC 6962 SHA-256 Merkle governance.

All in **~21.5K lines of pure-`std` Blood** (~5× leaner than the ~108K-line Rust codebase) with **50/50 release tests passing** (including hard `@budget(max_heap_allocs: 1)` enforcement) and **6 correctness/security bugs fixed** over `agent_wiki_rs`.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

---

### Benchmarks vs `agent_wiki_rs`

Measured head-to-head on the **same AMD Zen 4 (`x86-64-v3` + AVX-512 VNNI) machine** comparing `agent_wiki_blood` (`BLOOD_CPU=native --release --opt 3 --lto full` + PGO) against `agent_wiki_rs` (`cargo build --release`):

#### Retrieval Accuracy, Compression & Safety
| Track | `agent_wiki_blood` (`v0.1.0`) | `agent_wiki_rs` (`v0.26.0`) | Advantage |
|---|---:|---:|---|
| **Track 1 — Multi-Hop / N-ary / Forward** | **MRR `0.972` · NDCG@10 `0.974`** · R@5 100.0% · 3-Hop 100.0% | MRR `0.944` · NDCG@10 `0.953` · R@5 100.0% · 3-Hop 100.0% | **`+0.028` MRR / `+0.021` NDCG@10** |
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

#### Scale & Subsystem Latency
| Benchmark | `agent_wiki_blood` (`v0.1.0`) | `agent_wiki_rs` (`v0.26.0`) | Speedup |
|---|---:|---:|---:|
| **Search p50 / p95 (`500` nodes)** | **`256 / 313 µs`** (`7` allocs/q) | `789 / 1009 µs` | **3.08× / 3.22×** |
| **Search p50 / p95 (`2,000` nodes)** | **`358 / 452 µs`** (`4` allocs/q) | `1016 / 2368 µs` | **2.84× / 5.24×** |
| **Search p50 / p95 (`5,000` nodes)** | **`538 / 642 µs`** (**`1` alloc/q!**) | `1308 / 1831 µs` | **2.43× / 2.85×** |
| **Search p50 / p95 (`10,000` nodes)** | **`582 / 1115 µs`** (**`1` alloc/q!**) | `1364 / 2352 µs` | **2.34× / 2.11×** |
| **Search p50 (`25,000` nodes)** | **`648 µs`** (**`1` alloc/q**; Pack **`771 µs`**) | `1200 µs` | **1.85×** |
| **Context Pack p50 (`10,000` nodes)** | **`689 µs`** | `2363 µs` | **3.43×** |
| **Dream Consolidation (`500 / 2K / 5K / 10K`)** | **`1.00 / 3.67 / 9.93 / 21.81 ms`** | `3.33 / 20.78 / 41.15 / 80.14 ms` | **3.33× / 5.66× / 4.14× / 3.67×** |
| **Workspace Sync (Cold / Incr Skip)** | **`0.46 ms / 0.36 ms`** | `1.56 ms / 1.59 ms` | **3.39× / 4.42×** |
| **2.5K Snapshot Save / WAL Append** | **`2,116 µs` (AWBN v2) / `63 µs`** | `26,217 µs` (JSON) / `325 µs` | **12.39× / 5.16×** |
| **Polling File Watcher No-Op Tick** | **`0.06 ms` (`63 µs`)** | `0.15 ms` | **2.50×** |
| **`wiki://` Bloom-2048 VFS (2K Deep-4)** | **Cold `1.86 ms` · Warm `65.64 µs`** | Cold `9.69 ms` · Warm `381.8 µs` | **5.21× / 5.82×** |
| **Session Search (`1,000` Episodes)** | **`0.31 µs`** | `2.00 µs` | **6.45×** |
| **Int8 HNSW (`5K × 64d`, 100% R@10)** | **`17 µs` p50** (Exact VNNI **`52 µs`**) | `31.0 µs` | **1.82×** |
| **RaBitQ-4bit HNSW (`2.5K × 128d`, 100% R@10)** | **`17 µs` p50** (`.rq4` 16n **`42 µs`**) | `44.0 µs` (`.rq4` `55.0 µs`) | **2.59× / 1.31×** |
| **Incremental 1-Node Lexical Sync** | **`6 µs`** | `19 µs` | **3.17×** |
| **Static HTML Atlas Render** | **`0.04 ms`** | `0.85 ms` | **21.2×** |
| **Standing `MentalModel` O(1) `CARA`** | **`58 ns` (`0.06 µs`)** | `2.0 µs` | **34.5×** |
| **`QAnything` FAQ Direct-Hit Cache** | **`0.26 µs`** | `25.6 µs` | **98.5×** |
| **Warm Local Daemon Round-Trip** | **`8 µs` SEARCH (`7 µs` PING, Unix socket)** | `46.9 µs` (TCP loopback) | **5.86×** |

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

### Installation

1. Clone the repository:
   ```sh
   git clone https://github.com/aswin402/agent_wiki_blood.git
   cd agent_wiki_blood
   ```
2. Typecheck and run all 42 native unit tests:
   ```sh
   blood check --all-errors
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
# Run the complete head-to-head benchmark suite (Tracks 1–50)
./target/agent_wiki_blood bench

# Incrementally sync a workspace (Markdown, AGENTS.md, SKILL.md, Blood/Rust/TS/Py/Go code)
./target/agent_wiki_blood sync . wiki.awbin

# Inspect store statistics
./target/agent_wiki_blood stats wiki.awbin

# Run 5-stage cognitive-spectral search
./target/agent_wiki_blood search wiki.awbin "hypergraph ppr diffusion"

# Submodular token-budgeted context packing (e.g., 600 tokens)
./target/agent_wiki_blood pack wiki.awbin 600 "wal checkpoint recovery"

# Run multi-check wiki & AgentShield security lint
./target/agent_wiki_blood lint wiki.awbin

# Launch the JSON-RPC 2.0 Stdio MCP server (Core 12-tool profile + wiki:// resources)
./target/agent_wiki_blood mcp wiki.awbin

# Launch the 0600-permissioned warm Unix-domain-socket daemon
./target/agent_wiki_blood daemon wiki.awbin /tmp/agent_wiki.sock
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
├── package.blood                 # Package manifest (v0.0.1, zero external deps)
├── main.blood                    # Entrypoint providing std.sys.Host
└── src/
    ├── wiki.blood                # High-level AgentWiki facade
    ├── cli.blood                 # Production CLI (bench/sync/search/pack/lint/stats/mcp/daemon)
    ├── error.blood               # Unified WikiError
    ├── model/                    # IDs, Allen-13 temporal, Jøsang opinions, spatial, nodes, edges, ontology, blocks, teams
    ├── graph/                    # Dense O(1) store, AGM belief revision, topology, co-access, ER, algo, communities, branch, causal
    ├── retrieval/                # Tokenizer, Block-Max WAND lexical, AVX2 MaxSim, flat-CSR PPR, CELF packer, cognitive,
    │                             # AVX-512 VNNI Int8 HNSW, RaBitQ-4bit, TurboQuant, LEANN, Bloom VFS, query cache,
    │                             # SmartCrusher+CCR, auto-router, PageIndex v2, GraphRAG/PCST/DeepResearch/ReWOO/FAQ, SessionSearch
    ├── ingest/                   # Temporal anchor, transcript extractor, Markdown & polyglot code parsers, incremental sync
    ├── evolve/                   # Privacy redaction, feedback bandits, MDL workflow miner, dream/LPA, Pareto gate, Ed25519 safety/lint
    ├── io/                       # AWBN v2 binary snapshots, FNV-1a WAL, .awslab cold slab, Fs.Lock, Unix daemon,
    │                             # JSON v15 / OKF v0.3 / MarkItDown DEFLATE / Mermaid / Static HTML, JSON-RPC 2.0 MCP server
    └── bench/                    # Benchmark datasets & head-to-head comparative benchmark runner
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
- [ ] **v0.2.0 — Multi-Core Parallel `sync_dir` & `dream` (`std.tasks`) + Zero-Copy `mmap` Snapshots**
- [ ] **v0.3.0 — Live TCP `llama.cpp` Sidecar Socket Driver & Interactive TUI Explorer**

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
[version-shield]: https://img.shields.io/badge/version-0.1.0-crimson?style=for-the-badge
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

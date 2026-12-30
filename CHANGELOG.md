# Changelog

All notable changes to **AgentWiki Blood** (`agent_wiki_blood`) are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [0.0.1] — 2026-12-30

Initial native **Blood (`v0.0.24`)** release: a complete, pure-`std`, zero-external-dependency re-architecture of [`agent_wiki_rs`](https://github.com/aswin402/agent_wiki_rs) that **beats the compiled Rust `--release` baseline on latency, tail latency, memory efficiency, binary I/O, and multi-hop accuracy** while compressing the codebase from ~108,000 lines of Rust to **20,549 lines of idiomatic Blood**.

### ✨ New Features

#### Core Domain Model & Dense Hypergraph Store
- **Dense `O(1)` Slot-Indexed Hypergraph Store (`src/graph/store.blood`)**: Direct slot-indexed storage (`NodeId(k) -> slot k - 1`) with 26 typed `EdgeKind`s, 10 `ParticipantRole`s, n-ary hyperedges, unified RBAC (`AccessPolicy` + `TeamRegistry`), bi-temporal intervals (all 13 Allen interval relations), Jøsang Subjective Logic opinions, WGS84 spatial haversine filtering, ontology closures, and Letta-style CAS `CoreMemoryBlock`s.
- **AGM Belief Revision (`src/graph/belief_revision.blood`)**: Automated supersession, downstream epistemic uncertainty propagation, contraction, active conflict detection, and `Extends` / `Derives` memory relations.
- **Advanced Graph Algorithms (`src/graph/algo.blood`, `communities.blood`, `branch.blood`, `causal.blood`, `topology.blood`)**:
  - Cooper–Harvey–Kennedy immediate dominators, iterative Tarjan SCC / articulation points & bridges (SPOF), bidirectional weighted Dijkstra, feedback-arc cycle breakers, VF2 typed subgraph motif matcher, and semi-naive Datalog with proof trees.
  - 2-phase Louvain/Leiden modularity community detection with Shannon dispersion entropy, dynamic top-down community pruning, and incremental delta community updates.
  - Git-style copy-on-write knowledge branches with cherry-pick and 3-way AGM semantic merge.
  - Allen-13 anachronistic causal chain pruning, Steiner-tree semantic SQL join planner with fan-out chasm guard, and 40-step `AMA-Bench` trajectory causal tracer.

#### 5-Stage Cognitive-Spectral Retrieval & Hardware SIMD Vector Engines
- **5-Stage Cognitive Retrieval Pipeline (`src/retrieval/cognitive.blood`)**: Zero-allocation dense-slot scratchpads combining BM25+ / Block-Max WAND (`64`-doc skip blocks) + trigram arena + AVX2 FMA `ColBERT MaxSim` + L2-resident flat CSR Conjunctive Heat Kernel Hypergraph Diffusion + ACT-R activation + Subjective Logic + non-stationary Page-Hinkley / Beta routing bandits + pitfall gating.
- **Hardware AVX-512 VNNI Vector ANN Engines**:
  - **Int8 HNSW (`src/retrieval/vector_index.blood`)**: `+128`-shifted `u8x64.usdot` (`VPDPBUSD`) single-instruction 64-dim dot products, flat contiguous Layer-0 adjacency slab, hoisted ZMM query registers, and Malkov & Yashunin Algorithm 4 diversity neighbor selection.
  - **Extended `RaBitQ-4bit` HNSW (`src/retrieval/rabitq.blood`)**: Split-half 4-bit nibble packing (`7.11×` RAM compression vs FP32, 1 cache line per 128-dim vector) evaluated in 5 hardware SIMD instructions (`VPDPBUSD`) with `.rq4` v3 binary cache persistence.
  - **`TurboQuant` 2/4-bit + QJL (`src/retrieval/turboquant.blood`)**: FWHT + Lloyd-Max Gaussian codebooks + 1-bit QJL `popcount` residual correction + native bitmask pre-filtering + `.tq` persistence.
  - **`LEANN` CSR Index (`src/retrieval/leann.blood`)**: >90% storage savings via pruned bidirectional CSR + FWHT SimHash two-level AQ → EQ recomputation.
- **Context Packing, Compression & Frontier RAG**:
  - Multi-resolution CELF submodular knapsack packer (`src/retrieval/packer.blood`) with incremental `O(m)` Facility Location delta, `CacheAligner`, `LongContextReorder`, and cross-turn `SessionContextWindow`.
  - Bloom-2048 `wiki://` VFS (`src/retrieval/vfs.blood`), LRU semantic query cache with numeric/ACL/revision/TTL guards (`src/retrieval/query_cache.blood`), Headroom `SmartCrusher` + lossless `CCR` (`src/retrieval/compressor.blood`), 6-intent domain-agnostic Auto-Router (`src/retrieval/auto_router.blood`), fenced-code-safe `PageIndex v2` + `PageIndexForest` (`src/retrieval/pageindex.blood`), unified Local/Global/DRIFT/Lazy `GraphRAG` + PCST/PathRAG + 3-pass `DeepResearch` + `HippoRAG 2` + `QAnything` FAQ Direct-Hit (`src/retrieval/graph_rag.blood`), and sub-microsecond `SessionIndex` (`src/retrieval/session_search.blood`).

#### Ingestion, Evolution & Self-Improvement
- **Polyglot Ingestion (`src/ingest/`)**: Hinnant civil calendar + relative temporal anchoring, multi-session transcript claim/causal/remedy/pitfall extractor, Markdown/YAML frontmatter/wikilink parser, polyglot code symbol extractor (Rust, Blood, TS/JS, Python, Go), and incremental hash-skipping workspace sync preserving bandit stats on edits.
- **Closed-Loop Self-Improvement (`src/evolve/`)**: Write-time PII/secret redaction, online episode feedback with automatic pitfall synthesis, exact MDL sequential workflow induction, zero-String-alloc PPJoin dream consolidation + flat-CSR deterministic LPA + UCB pruning, Pareto non-regression promotion gate, `MemEvolve` coordinate ascent, exact log-space `McNemar` p-values, O(1) `MentalModel` (`CARA`) standing cache, and multi-check wiki lint.

#### 🛡️ Security & Cryptographic Governance
- **Native RFC 8032 Ed25519 & RFC 6962 Merkle (`src/evolve/safety.blood`)**: Built directly on Blood's `std.crypto.ed25519_*` and hardware SHA-NI `std.crypto.Sha256` with RFC 8785 JCS canonical payloads and kill-switch revocation.
- **Compositional Defenses**: `AgentShield` prompt-injection / exfiltration / destructive-command scanner, `WriteChannel` trust caps, `TAME` misevolution guard, Anti-Over-Consolidation guard, and Surprise/Entropy write gating.

#### 🧰 Production Runtime, Persistence, MCP & CLI
- **Binary Snapshots, WAL & Cold Body Slab (`src/io/`)**: `AWBN` v2 direct-typed binary snapshot with SHA-256 integrity trailer, FNV-1a checksummed append-only WAL with corrupt-tail recovery, `.awslab` cold L2 body dehydration with O(1) `pread` (`read_exact_at`) SHA-256-verified hydration, OS-native linear `Fs.Lock`, Schema `v15` JSON, OKF `v0.3`, `MarkItDown` (HTML + RFC-1951 DEFLATE ZIP/Office XML via `std.compress.deflate`), Mermaid flowchart export, and Static HTML Atlas.
- **Warm Local Unix-Domain-Socket Daemon (`src/io/daemon.blood`)**: `0600`-permissioned local Unix socket server with length-prefixed framing (`9 µs` warm search round-trip).
- **JSON-RPC 2.0 Stdio MCP Server & CLI (`src/io/mcp.blood`, `src/cli.blood`)**: Lean `Core` 12-tool profile, `wiki://` resources, `Code Mode` `wiki_pipe`, and full `agent_wiki` CLI (`bench`, `sync`, `search`, `pack`, `lint`, `stats`, `mcp`, `daemon`).

---

### ⚡ Performance & Benchmarking (PGO + Full-LTO vs Same-Machine Rust `--release`)

Measured head-to-head on Zen 4 (`x86-64-v3` + AVX-512 VNNI):

- **Track 1 Multi-Hop Accuracy**: MRR **`0.972`** (vs Rust `0.944`, `+0.028`) · NDCG@10 **`0.974`** (vs Rust `0.953`, `+0.021`) · Recall@5 `100.0%` · 3-Hop `100.0%` · Clean `100.0%`.
- **Scale Query Latency**:
  - `500` nodes: **`242 / 283 µs`** p50/p95 (**3.26× / 3.57× faster** than Rust `789 / 1009 µs`)
  - `2,000` nodes: **`280 / 379 µs`** p50/p95 (**3.63× / 6.25× faster** than Rust `1016 / 2368 µs`)
  - `5,000` nodes: **`453 / 542 µs`** p50/p95 (**2.89× / 3.38× faster** than Rust `1308 / 1831 µs`, **`5` allocs/q**)
  - `10,000` nodes: **`483 / 868 µs`** p50/p95 (**2.82× / 2.71× faster**; Pack **`658 µs`** vs `2363 µs` = **3.59×**)
  - `25,000` nodes: **`600 µs`** p50 (**2.00× faster** than Rust `1200 µs`; Pack **`778 µs`**, **`5` allocs/q**)
- **Dream Consolidation**: `4.59 ms` @ 2K (**4.53×**), `12.42 ms` @ 5K (**3.31×**), `29.46 ms` @ 10K (**2.72×**).
- **Vector ANN (100% Recall@10)**: Int8 HNSW (5K×64d) **`23 µs`** (vs `31 µs`); RaBitQ-4bit (2.5K×128d) **`20 µs`** (vs `44 µs`, **2.20× faster** + **`7.11×`** vs `5.57×` compression).
- **Runtime & Storage**: Warm Unix Daemon **`9 µs`** (**5.21×** vs Rust TCP `46.9 µs`); `wiki://` VFS 2K Warm **`34.81 µs`** (**10.97×** vs `381.8 µs`); SessionSearch 1K **`0.35 µs`** (**5.71×**); Incr 1-Node Lex **`8 µs`** (**2.38×**); WAL Append **`75 µs`** (**4.33×**); MentalModel O(1) **`71 ns`** (**28.6×**); FAQ Direct-Hit **`0.27 µs`** (**94.8×**); Static HTML **`0.04 ms`** (**21.2×**); `.awslab` RAM cut **`99.7%`** (vs `98.8%`).

---

### 🐛 Bug Fixes Over `agent_wiki_rs`

- **Entity Resolution Immutability Ordering**: Fixed `merge_entity_nodes` to validate `duplicate.immutable` *before* rewiring hyperedges, preventing partial graph corruption on immutable nodes.
- **HNSW Entry-Point Re-Election on Delete**: Fixed `HnswIndex.remove` to re-elect the highest-layer active node when tombstoning the current entry point.
- **LEANN Slot-to-NodeId Mapping**: Fixed sparse/deleted `NodeId` vs dense slot index mismatch in `LeannCsrIndex` and added bidirectional CSR edges + FWHT SimHash AQ for 100% outlier reachability.
- **Strict Citation Parsing (`ReWOO`)**: Fixed `'n'`-prefix stripping bug so words like `neo4j` or `n4j` are never misparsed as `[N4]` node citations.
- **FAQ Exact Repeat Counting**: Fixed `FaqDirectCache` so hit counts increment accurately on every canonical repeat lookup.
- **Complete `AgentShield` Coverage**: Removed the blind `README.md` security bypass so prompt-injection and exfiltration payloads hidden in `README.md` are caught consistently.

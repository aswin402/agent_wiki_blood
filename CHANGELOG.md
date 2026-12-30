# Changelog

All notable changes to **AgentWiki Blood** (`agent_wiki_blood`) are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [0.2.0] — 2026-12-30

**Perfect Track-1 Multi-Hop (`MRR = 1.000`, `NDCG@10 = 1.000`), Live TCP/Stdio Daily-Driver Servers, Real `llama.cpp` TCP Client, Multi-Core `PoolTasks` Parallelism, Zero-Copy `mmap`, 100K-Node Scale Tier, Zero-Warning `blood lint`, and GitHub Actions CI.**

### ✨ New Features

- **Live Streamable HTTP/1.1 + SSE MCP Server (`src/io/http_mcp.blood`, `http-mcp` CLI)**: Added `serve_http_mcp_tcp` / `serve_http_mcp_on_listener` / `read_http_request_from_fd` binding `127.0.0.1:<port>` via `std.sys.Net.listen`, serving `POST /mcp` (JSON + `text/event-stream` SSE) and `GET /health` with loopback CSRF/Origin guards and full end-to-end live TCP loopback integration testing.
- **Live Streaming Stdio MCP & `Content-Length` Wiki LSP 3.17 Servers (`src/io/mcp.blood`, `src/io/lsp.blood`, `lsp` CLI)**:
  - Upgraded `serve_mcp_stdio` to stream requests line-by-line immediately via `std.sys.Stdio.read_in` (no EOF blocking) and added `wiki_retain`, `wiki_dream`, and `wiki_dispatch` tool execution.
  - Added `serve_lsp_stdio` and `drain_lsp_frames` handling `Content-Length`-framed LSP 3.17 frames (`initialize`, `textDocument/completion`, `textDocument/hover`, `textDocument/references`, `workspace/symbol`, `shutdown`, `exit`).
- **Live Polling Workspace Watcher Loop (`src/io/watch.blood`, `watch` CLI)**: Added `run_watch_loop` polling via `std.time.sleep`, screening edits through `AgentShield`, and atomically persisting updated `AWBN v2` snapshots whenever files change.
- **Real Live TCP `llama.cpp` `/embedding` Batch Client (`src/retrieval/neural_client.blood`)**: Added `call_llamacpp_embed_batch`, `parse_llamacpp_embedding_response` (supporting batched llama.cpp arrays, single objects, token-level nested arrays, and OpenAI `data` envelopes), SSRF URL guarding, MRL truncation + L2 renormalization, graceful offline fallback (`embed_batch_with_fallback`), and a live TCP loopback mock-server test.
- **Daily-Driver CLI Subcommands (`src/cli.blood`)**: Wired `http-mcp <db> [port]`, `watch <dir> <db> [interval_ms]`, `lsp <db>`, `dream <db>`, and `mcp-config <db> [bin]` (prints ready-to-paste JSON for Claude Code / Cursor / Antigravity / OpenCode).
- **GitHub Actions CI & Automated Tag Releases (`.github/workflows/ci.yml`)**: Verifies SHA-256-checked Blood `v0.0.24` installation, `blood check --all-errors`, zero-warning `blood lint`, `blood test --release`, native binary build, full CLI smoke suite, and automatic GitHub Release binary attachment on `v*` tags.

### ⚡ Performance, Scaling & Multi-Core Parallelism

- **Perfect Track-1 Multi-Hop / N-ary Accuracy (`MRR = 1.000`, `NDCG@10 = 1.000`)**: Added principled intermediate `.Entity` bridge demotion when `procedural_intent && has_proc_cand` in `src/retrieval/cognitive.blood`, lifting Track 1 from `MRR 0.972 / NDCG@10 0.974` to a perfect **`MRR = 1.000` / `NDCG@10 = 1.000`** (`+0.056` MRR / `+0.047` NDCG@10 over Rust `0.944 / 0.953`) with zero regression across all other tracks.
- **100,000-Node Scale Benchmark Tier (`src/bench/runner.blood`)**: Verified 5-stage Cognitive-Spectral retrieval at **100,000 nodes + ~125,000 hyperedges** at **`2.55 ms` p50 (`4.38 ms` p95)**, Context Pack **`2.75 ms`**, and **`1` heap allocation per query**!
- **Multi-Core `std.tasks.PoolTasks` Parallelism (`Track 51`)**:
  - Lock-free read-only AVX-512 VNNI `Rabitq4BitHnswIndex.search_ro` + `search_batch_parallel` (`par_map` across CPU cores): 128× 128d queries drop from `2,664 µs` (1 core) → **`769 µs`** (**`3.46×` speedup**, `1280/1280` exact parity, ~166K QPS amortized).
  - Parallel file read, FNV-1a hashing, and Markdown/Code parsing in `sync_directory_parallel` (`>= 16` files) with deterministic sorted graph commits.
  - Parallel node tokenization & FNV-1a fingerprinting in `run_dream_cycle_parallel` (`>= 4,096` candidates).
- **Zero-Copy OS `mmap` Binary Loading (`src/io/binary_store.blood`, `src/retrieval/rabitq.blood`)**: Added `load_binary_snapshot_mmap` and adaptive `>= 64 KB` zero-copy `std.sys.Fs.mmap_ro_os` loading for `.awbin` v2 and `.rq4` v3 files (avoiding raw heap file copies on large stores while skipping TLB shootdowns on tiny `< 64 KB` files).
- **Warm Daemon & Direct-Hit Speed**: Warm Unix Daemon **`7 µs` SEARCH (`6 µs` PING, 6.70× vs Rust TCP `46.9 µs`)**; `FAQ Direct-Hit` **`0.23 µs` (111.3× vs Rust `25.6 µs`)**; `MentalModel O(1)` **`59 ns` (33.9×)**; `SessionSearch 1K` **`0.30 µs` (6.67×)**; `25K` search **`592 µs`** (**2.03×** vs Rust `1200 µs`, **`1` alloc/q**).

### 🧹 Code Quality & Linting

- **Zero-Warning `blood lint` Gate (`blood-lint.json`)**: Fixed all 62 code warnings across the codebase — including a real multi-byte UTF-8 safety guard (`unsafe_text_push_byte`) in `src/evolve/privacy.blood`, 46 `silent_catch` and 11 `empty_catch_swallow` error handlers, 3 `unused_local` bindings, `clone_in_loop`, pre-reserved scratch growth (`while_push_grow`) in `cognitive.blood` & `lexical.blood`, and `@overflow(wrap)` on `int8_usdot_shifted_simd`.
- **52/52 Release Tests Passing (`blood test --release`)** across 23,064 lines of pure-`std` Blood (`2.4 MB` PGO + Full-LTO binary).

---

## [0.1.0] — 2026-12-30

**Full 50-Track Feature Parity + Single-Allocation Cognitive Search (`@budget(max_heap_allocs: 1)`) + Performance Round 4.**

### ✨ New Features (Closing All Remaining `agent_wiki_rs` Gaps)

- **Streamable HTTP/1.1 + SSE MCP Server (`src/io/http_mcp.blood`)**: `POST /mcp` with `text/event-stream` SSE framing, `GET /health`, loopback-only CSRF/Origin protection, and SSRF sidecar URL validation (Tracks 40B & 49).
- **`llama.cpp` Asymmetric Embedding Presets & `Julia-1` Reranker (`src/retrieval/neural_client.blood`)**: All 7 asymmetric query/document instruction presets (`Qwen3-Embedding`, `nomic-embed-text-v1.5`, `bge-m3`, `e5-mistral-7b-instruct`, `gte-Qwen2-1.5B-instruct`, `snowflake-arctic-embed-m`, `embeddinggemma-300m`), batched `/embedding` JSON wire format, Matryoshka (`MRL`) truncation + L2 normalization (`>21×` RAM compression with `RaBitQ-4bit`), and `Julia-1` System-1 offline-safe reranking (Tracks 43 & 44).
- **Real-Time Polling Workspace Watcher (`src/io/watch.blood`)**: Content-hash incremental watcher with inline `AgentShield` poisoning blocks and `63 µs` (`0.06 ms`) no-op ticks (Track 19B).
- **Pure-Blood Wiki LSP 3.17 Server (`src/io/lsp.blood`)**: `initialize`, `[[Wikilink]]` `textDocument/completion`, `textDocument/hover`, `textDocument/references` backlinks, and `workspace/symbol` (Track 39).
- **`ast-grep` Structural CST Matcher & Incremental Stack Graphs (`src/graph/stack_graph.blood`)**: Metavariable (`$VAR`) pattern matching + auto-fix rewriting, cross-file `PushSymbol`/`PopSymbol` Stack Graph resolution, and Graphviz DOT export (Tracks 33B & 39).
- **Agent Ecosystem Interop (`src/io/interop.blood`)**: Portable Letta-compatible `.af` Agent File JSON export/import, `MemCube` ACL/TTL/SHA-256 tamper-evident capsules, `DOX` hierarchical `AGENTS.md` inheritance guard, Git `MemFS` snapshot renderer, and 6-harness `Skill_Seekers` packager (Tracks 16, 18, 22, 38).
- **Evaluation & Memory Compression Suite (`src/evolve/eval_suite.blood`)**: Pure-Blood `Ragas` Faithfulness Triad, `SkillOpt` Tabu-buffer evolution, `ACE` Playbook bullet-credit pruning, `xMemory` decoupling (`82.8%` savings), `MeMo` 5-stage SFT JSONL exporter, `Memorilla` K-slot compression, and external eval adapters (`LoCoMo`, `LongMemEval`, `SWE-bench` Localization — 100%/100%/100%) (Tracks 15, 20, 24, 45–47).
- **CLI Additions (`src/cli.blood`)**: Added `export-json`, `export-af`, and `export-dot` subcommands.

### ⚡ Performance Round 4 (Profile-Driven PGO + Full-LTO)

- **Hard `@budget(max_heap_allocs: 1)` on 5-Stage Cognitive Search**: Hoisted `LexicalIndex` Block-Max WAND cursors/heaps, `raw_hits_buf`, and `ppr_hits_buf`; replaced `std.Vec.sort_by` merge-sort temp buffers with zero-alloc in-place ShellSort; eliminated query `.clone()` and `tokenize_raw_words()` allocations in `cognitive.blood` — dropping 5K–25K search to **`1` heap allocation per query** (enforced by a compile+runtime `@budget(max_heap_allocs: 1)` regression test!).
- **Split Cold/Hot Heat Kernel & Eliminated Loop Overflow Traps**: Split `run_flat_heat_kernel` into `@inline(never) @overflow(wrap) diffuse_neutral_fast` and `@cold diffuse_dynamic_slow`, added exponential galloping search (`gallop_block`) to Block-Max WAND, and annotated tight index loops in `vector_index.blood`, `rabitq.blood`, and `dream.blood` with `@overflow(wrap)`:
  - **Int8 HNSW (5K×64d, 100% R@10)**: `23 µs` → **`17 µs` p50** (**1.82×** vs Rust `31.0 µs`, Exact VNNI **`52 µs`**)
  - **RaBitQ-4bit HNSW (2.5K×128d, 100% R@10)**: `20 µs` → **`17 µs` p50** (**2.59×** vs Rust `44.0 µs`; `.rq4` 16n load **`42 µs`** vs `55 µs`, 2.5Kn load **`262 µs`**)
  - **Dream Consolidation**: 2K **`3.67 ms`** (**5.66×**), 5K **`9.93 ms`** (**4.14×**), 10K **`21.81 ms`** (**3.67×**)
  - **2.5K `AWBN v2` Snapshot Save**: `5,479 µs` → **`2,116 µs`** (**12.39×** vs Rust JSON `26,217 µs`)
  - **Workspace Sync**: Cold **`0.46 ms`** (**3.39×**), Incr **`0.36 ms`** (**4.42×**); **Polling Watch No-Op Tick**: **`0.06 ms`** (**2.50×** vs Rust `0.15 ms`)
  - **Warm Unix Daemon**: **`8 µs`** SEARCH (`7 µs` PING, **5.86×** vs Rust TCP `46.9 µs`); **SessionSearch 1K**: **`0.31 µs`** (**6.45×**); **MentalModel O(1)**: **`58 ns`** (**34.5×**); **FAQ Direct-Hit**: **`0.26 µs`** (**98.5×**)
- **50/50 Release Tests Passing (`blood test --release`)** with all 50 benchmark tracks verified end-to-end.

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

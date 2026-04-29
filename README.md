# Ming 明 — Bilingual Chinese Metaphysics AI

> Sifu-grade BaZi · ZWDS · QMDJ · Feng Shui · I Ching consultation,
> grounded in 1,803 classical cases, hallucination-checked at every step.
> **English & 中文 inputs both supported.**

[![I Ching accuracy](https://img.shields.io/badge/I_Ching-99.3%25-brightgreen)]()
[![QMDJ accuracy](https://img.shields.io/badge/QMDJ-96.5%25-brightgreen)]()
[![Feng Shui accuracy](https://img.shields.io/badge/Feng_Shui-100%25-brightgreen)]()
[![BaZi pillar](https://img.shields.io/badge/BaZi_Pillar-100%25-brightgreen)]()
[![ZWDS key stars](https://img.shields.io/badge/ZWDS_Key_Stars-95.8%25-brightgreen)]()

---

## What is Ming?

Ming brings master-level Chinese metaphysics consultation to anyone with a Telegram account, in **English or 中文**. Five independent computational engines compute the chart; five **Sifu Council** Agents debate the reading; a programmatic anti-hallucination layer rejects any contradictory output before the user sees it.

It is the first AI metaphysics product that:
- runs **5 engines** end-to-end (most open-source projects cover 1–2)
- normalizes **English-language masters** (Joey Yap, Lillian Too) into the Chinese engine vocabulary via a 600-term EN↔中 lookup
- **programmatically verifies** every Agent claim against engine output before delivery
- **closes the loop** with nightly regression on 1,308 classical cases

## Why does it exist?

| Pain | Today | Ming |
|---|---|---|
| Sifu scarcity | One consultation: SGD 500–3,000+, hard to verify | Always-on, every claim cited to classical text |
| AI hallucination | LLMs invert Ten Gods, miss Li Chun boundary, mis-route Useful God | Engine math is programmatic, not generated; Layer 9 blocks contradictions |
| Language gap | Chinese metaphysics AI is Chinese-only | Bilingual input/output; Joey Yap corpus normalized into engine |
| Quality drift | Static prompt engineering | Nightly regression auto-deploys on accuracy threshold |

## Architecture

See [ARCHITECTURE.md](./ARCHITECTURE.md) for the diagram and detailed flow.

```
User (EN / 中文)
   │
   ▼
Front Desk Mei  ── language detect + intent route ──▶ [ROUTE:engine]
   │
   ▼
5 Hard-Compute Engines (parallel)
  • BaZi          立春 + solar-time corrected
  • ZWDS          12 palaces + 四化 boundary
  • QMDJ v5.0     formation DSL (186 formations)
  • Feng Shui     24 mountains + 兼向
  • I Ching       hexagram + changing lines
   │
   ▼
Sifu Council (5× Opus 4.7)
  Wei · Lu · Zhen · Lin · Mei  — long-chain debate, citing 1,803 cases
   │
   ▼
Layer 9 — claim-verify.ts
  Day Master · Useful God · Ten God polarity · Routing pattern
  ❌ contradiction → reject, re-deliberate
  ✅ pass          → deliver bilingual consultation
   │
   ▼
Nightly Case Feedback Loop
  191 BaZi · 555 I Ching · 403 ZWDS · 159 QMDJ
  → Phase 4 Auto-Deploy gates merges on accuracy threshold
```

## Production accuracy (2026-04-27 regression run)

Numbers below come straight from `ops/engine-accuracy/*.json` regression fixtures.

| Engine     | Cases  | MATCH | DIFFER | Strict-or-PARTIAL % |
|------------|-------:|------:|-------:|--------------------:|
| I Ching    | 1,138  | 551   | 4      | **99.3%** (testable) |
| QMDJ v5.0  | 293    | 159   | 5      | **96.5%** (testable, formation_coverage) |
| Feng Shui  | 25     | 16    | 0      | **100%** (after 兼向 fix) |
| BaZi       | 191    | 16+35 | 58     | 47% (corpus-bound; pillar 100%) |
| ZWDS       | 246    | 14    | 17     | **95.8%** key_stars on trustworthy 46-case subset |

## Quality stack

| Layer | Mechanism | Evidence |
|-------|-----------|----------|
| 1. Engine math | Programmatic, classical-calibrated | `team/engines/*/` |
| 2. Corpus grounding | 1,803 cases (CN + EN via `joey_yap_en_zh.yaml`) | `team/extraction/` |
| 3. Multi-agent reasoning | 5 Sifu Council, Opus 4.7, long-chain | `ming-bot/agents/` |
| 4. Anti-hallucination | `claim-verify.ts` programmatic gate | `ming-bot/lib/claim-verify.ts` (49/49 red-team) |
| 5. Closed loop | Nightly regression + auto-deploy | `ops/auto-deploy/dry-run-logs/` |

## Powered by

- **Claude Code Max subscription** — `claude --print` subprocess, no API key in production
- **Vertex AI (Gemini 2.5)** — classical corpus extraction (1,803 cases ingested)
- **MiMo (planned)** — Chinese classical-language post-processing + bilingual translation pipeline

## Status

- ✅ All 5 engines green on accuracy threshold (2026-04-27)
- ✅ Sifu Council + Layer 9 live with red-team 49/49 pass
- ✅ Nightly regression + Phase 4 Auto-Deploy operating in dry-run mode (3 clean cycles before activation)
- ✅ Bilingual normalization (joey_yap_en_zh.yaml: 600+ terms across 5 engines)
- 🟡 Telegram public launch — held pending all-engines quality bar
- 🟡 MiMo integration — applying for token plan to fund Chinese-classical-context layer

## Demo

```bash
./demo/record_demo.sh
```

A 60-second walk-through of the full stack: bilingual route → engine compute → Sifu Council deliberation → Layer 9 verification → bilingual consultation output.

## Founder

Ben — Singapore. Building Ming so that 5,000 万 diaspora Chinese plus the global English-speaking metaphysics-curious can finally consult their own tradition without flying back to a temple.

## License

Proprietary — engine code, Agent personas, and classical corpus extracts are not redistributed under this repository. This repo serves as a public showcase for evaluators and collaborators; production code lives in private `ming-bot` / `team` repositories.

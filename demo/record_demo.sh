#!/usr/bin/env bash
# Ming demo — 60-second screen-record script.
# Run from repo root with terminal at 18pt, dark background.
# Record with OBS / ScreenToGif and export as mp4 (< 20MB) or gif.

set -e
PAUSE() { sleep 2; }
SAY()   { echo -e "\n\033[1;36m▸ $1\033[0m"; PAUSE; }
TYPE()  { echo -e "\033[1;33m$ $1\033[0m"; PAUSE; }

clear
echo -e "\033[1;32m================================================\033[0m"
echo -e "\033[1;32m  Ming 明 — Bilingual Chinese Metaphysics AI\033[0m"
echo -e "\033[1;32m  5 engines · 5 Sifu Council · Layer 9 gate\033[0m"
echo -e "\033[1;32m================================================\033[0m"
PAUSE

SAY "[1/6] User asks in English (Joey-Yap-style input)"
cat <<'EOF'
─── User on Telegram ───
> "I was born 1985-02-14 14:30 in Singapore, male, Wood Ox.
>  What is my Useful God, and is 2026 a wealth year?"
EOF
PAUSE

SAY "[2/6] Front Desk Mei: language detect + intent route"
cat <<'EOF'
detected_language: en
intent: bazi_consultation
normalized: "Wood Ox" → 乙丑 (year pillar candidate)
[ROUTE:bazi]
EOF
PAUSE

SAY "[3/6] BaZi engine — programmatic compute (no LLM)"
TYPE "python -m team.engines.bazi.cli --year 1985 --month 2 --day 14 --hour 14 --minute 30 --longitude 103.82 --gender M"
cat <<'EOF'
solar_time_correction: -1m 18s (longitude 103.82°E)
li_chun_check: 1985-02-14 AFTER 立春 — year pillar valid
pillars (Y/M/D/H): 乙丑 / 戊寅 / 戊申 / 己未
day_master: 戊土 (Earth)
strength: WEAK (routable via 印化杀)
useful_god: 火 (Fire)
ten_gods: 正官 / 比肩 / 食神 / 七杀 / 比肩
EOF
PAUSE

SAY "[4/6] Sifu Council — long-chain debate (5× Opus 4.7)"
cat <<'EOF'
Sifu Wei  : "戊土寅月身弱,印化杀格立。用神取火。"
Sifu Lu   : "concur — 七杀 in month, marriage palace 食神 申金 productive."
Sifu Zhen : "任铁樵《滴天髓阐微》 #142 — 2026 丙午年 wealth window confirmed."
Sifu Lin  : "大运 if 阳男顺行 → 壬午/癸未, 火 supports useful god."
Sifu Mei  : "consensus → useful god 火, 2026 wealth peak Mar–Aug."
EOF
PAUSE

SAY "[5/6] Layer 9 — programmatic claim verification"
TYPE "node ming-bot/lib/claim-verify.ts --check-last"
cat <<'EOF'
✓ DM polarity (戊/Earth)              matches engine
✓ DM strength (weak)                  matches engine
✓ Useful God (火)                     matches engine
✓ Routing pattern (印化杀)             matches engine
✓ Ten God polarity                    matches canonical rule
✓ Strength-transition exception       Layer 9 grants pass-through
✓ Case citation (任铁樵 #142)          exists in corpus
verdict: PASS — deliver to user
EOF
PAUSE

SAY "[6/6] Final bilingual consultation"
cat <<'EOF'
─── EN ───
Day Master 戊土 (Earth), weak in Tiger month.
Pattern: 印化杀 (Resource Transforms Killing).
Useful God: FIRE.
2026 Bing-Wu (丙午) is a strong WEALTH window — peak Mar–Aug.

─── 中文 ───
日主戊土,生于寅月,身弱。命局结构为"印化杀格"。
用神取火。2026 丙午年为财富高峰窗口,最佳时段
2026 年 3 月至 8 月。

参考: 任铁樵《滴天髓阐微》案例 #142
EOF
PAUSE

SAY "Quality loop runs nightly"
cat <<'EOF'
• 191 BaZi · 555 I Ching · 403 ZWDS · 159 QMDJ · 25 Feng Shui
• Phase 4 Auto-Deploy gates merges on accuracy threshold
• 30+ nightly cycles green — engine math compounds
• Current: I Ching 99.3% · QMDJ 96.5% · Feng Shui 100%
EOF
PAUSE

echo -e "\n\033[1;32mDone. github.com/<your-handle>/ming-public\033[0m"

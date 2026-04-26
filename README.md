# quant-resume-eval

Evaluation toolkit for early-career quant resumes (undergrad, MFE/MSCF, 1–2 yr experience), targeting hedge funds, prop trading firms, and bank quant desks.

Two complementary tools, designed to run as Claude Code skills/agents:

| Tool | Type | What it does |
|---|---|---|
| **`quant-resume-review`** | Skill | Deterministic checklist audit — 1-page rule, section order, 5-Question Test, Red Flag scan, Problem Label Bank, number-quality tier, bullet rewrite suggestions |
| **`quant-resume-critic`** | Subagent | 3-persona cold-read simulation — HF PM (Citadel/Millennium/Point72), Prop Trader (Jane Street/Citadel Securities/Tower), Bank Quant MD (Goldman/JPM/MS) |

The two are **independent and complementary**:
- `review` = "is my content strong?" (rubric-based)
- `critic` = "what does a specific recruiter see in 30 seconds?" (persona-based)

Run both for a complete picture before submitting.

---

## Installation

Clone this repo and copy into your Claude Code config:

```bash
git clone https://github.com/KimSuminTHU/quant-resume-eval.git
cd quant-resume-eval
bash install.sh
```

Or manually:

```bash
cp skills/quant-resume-review ~/.claude/skills/
cp agents/quant-resume-critic.md ~/.claude/agents/
```

---

## Usage

### Skill — `quant-resume-review`

Invoke directly when you share a resume:

```
> Review my resume at /path/to/resume.tex
```

Or trigger explicitly:

```
> /quant-resume-review /path/to/resume.tex
```

Output: a structured action plan grouped into 🟢 Strengths / 🟡 Medium / 🔴 Critical, with bullet-by-bullet rewrite suggestions and 1-page fit check.

### Subagent — `quant-resume-critic`

Use when you want an **independent cold-read** that doesn't see prior conversation. The subagent runs in isolated context and returns three persona verdicts:

```
> Run the quant-resume-critic on /path/to/resume.pdf
```

Output: per-persona verdict (interview funnel routing, top 2 strengths, top 2 concerns, 1 bullet to rewrite), plus a synthesis section.

### Recommended workflow

1. Draft your resume.
2. Run **`quant-resume-review`** → fix all 🔴 Critical issues.
3. Re-run **`quant-resume-review`** → confirm fixes, address 🟡 Medium issues.
4. Run **`quant-resume-critic`** → independent 30-second screen simulation.
5. Address persona concerns. Repeat critic if needed.

---

## What this toolkit does NOT do

- No layout / width checking — see [resume-width-check](https://github.com/KimSuminTHU) (separate tool, calibrated for a specific LaTeX template)
- No LaTeX template — bring your own
- No Chinese → English conversion
- No project-folder → bullet generation

This repo is intentionally minimal: **evaluation only**.

---

## Philosophy

> Make it easy to scan. Make it hard to ignore. Make it specific enough that the reader knows where to place you.

Both tools enforce:
- **Action verbs over passive voice** (`built` / `designed` / `achieved`, not `responsible for` / `worked on`)
- **Specific Problem Labels** (Mean Reversion Signal, Order Book Prediction — not "Research" or "ML")
- **Tier-1 numbers** (Sharpe, IC, hit rate, latency reduction, error rate — not "large datasets" or "significantly improved")
- **Sentence-style grammar** with required connectives (`using X, achieving Y, lifting Z from A to B`)

---

## License

MIT. See [LICENSE](LICENSE).

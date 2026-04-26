---
name: quant-resume-review
description: Reviews early-career quant resumes (undergrad, MFE/MSCF, 1-2 yr experience) against a fixed checklist — 1-page rule, section order, 5-Question Test, Red Flag scan, Problem Label Bank, number-quality tier, and bullet rewrite suggestions. Outputs a ranked action plan. Use when the user shares a resume file (.tex/.pdf/.md) and asks "review", "critique", "quant resume check", "레주메 리뷰", or "레주메 봐줘". Note: this skill is deterministic checklist-based; for an independent recruiter cold-read, use the `quant-resume-critic` subagent instead.
---

# Quant Resume Review Skill

Checklist-based review of early-career quant resumes (undergrad, MFE/MSCF, 1–2 yr experience). The goal is a resume that clears the **first 30-second recruiter scan** at hedge funds, prop firms, or bank quant desks.

## Core principle

> A quant resume should be easy to scan, hard to ignore, and specific enough to place the reader into the right interview funnel.

## When to invoke (vs other skills)

| Situation | Use this skill | Use instead |
|-----------|---------------|-------------|
| User shares full resume and asks for audit | ✅ | — |
| User wants bullet-level content improvements | ✅ | — |
| User wants cold-read recruiter simulation | ❌ | `quant-resume-critic` (subagent) |
| User wants layout / width check only | ❌ | `resume-width-check` |
| User asks to convert Chinese → English | ❌ | `resume-cn-to-en` |

Both this skill (rubric-based) and the critic (persona-based) are valuable — together they cover **"is my content strong?"** (this) and **"what does a specific recruiter see?"** (critic).

## Execution

### Step 1 — Read input

| Format | How |
|--------|-----|
| `.tex` | `Read` directly |
| `.pdf` | `pdftotext -layout` via Bash; fall back to asking user for text |
| `.md` or plain text | `Read` directly |

### Step 2 — 1-page rule check

Estimate whether content fits one page (bullet count, section count, whitespace). If not:
- Identify sections to compress (usually: Additional Info, Awards, Interests, long coursework lists)
- Propose specific bullet cuts

### Step 3 — Section order audit

Recommended order:

1. **EDUCATION** — always first
2. **WORK EXPERIENCE** or **PROJECTS** — whichever is stronger
3. **PUBLICATIONS** — if any
4. **SKILLS / COURSEWORK** — kept short
5. **ADDITIONAL INFORMATION / LEADERSHIP** — always last

If the resume deviates, suggest reordering.

### Step 4 — 5-Question Test on every bullet

Each bullet must answer:

1. **What problem?** Is the Problem Label specific? ("Research" ❌ vs "Mean Reversion Signal" ✅)
2. **What did you do?** Is the action verb active (`built`, `designed`, `implemented`)?
3. **How?** Is the method/data/tool stated concisely?
4. **Why did it matter?** Scale, context, importance?
5. **What happened?** Numeric outcome (Sharpe, IC, runtime, % improvement)?

If fewer than 3 are answered → flag as weak, propose a rewrite.

### Step 4b — Professional Bullet Grammar (MANDATORY)

Every bullet must be a **complete action-verb sentence**, not a comma-separated phrase list.

**❌ PHRASE-STYLE (disallowed):**
> Built pipeline on 500 stocks, 8 factors via Random Forest, test IC 0.042

Reads as a note-to-self. Looks unprofessional. Comma chains break scanning flow.

**✅ SENTENCE-STYLE (required):**
> Built an 8-factor cross-sectional pipeline on 500 US mid-caps using Random Forest, achieving test IC 0.042

Grammar template:
```
[Action verb] [object] [prepositional/participial clauses describing method, data, scale],
[outcome clause: "achieving X", "delivering Y", "lifting Z from A to B"]
```

**Required connective clauses** (at least one per bullet):
- `using [method]` — states the technique
- `on [data/universe]` — states the scope
- `across [N units]` — states the scale
- `achieving [metric]` / `delivering [metric]` / `lifting [metric] from X to Y` — states the outcome
- `vs [baseline]` — states the comparison baseline

**Transformations to apply during review:**

| ❌ Phrase-style chunk | ✅ Sentence connector |
|----------------------|----------------------|
| `, 8 factors, IC 0.042` | `using 8 factors, achieving IC 0.042` |
| `, Sharpe 1.35` | `with Sharpe 1.35` or `achieving Sharpe 1.35` |
| `, +15% excess return` | `delivering +15% excess return` |
| `, IR 0.6 to 0.85` | `lifting IR from 0.6 to 0.85` |
| `, top 3%` | `ranking in the top 3%` or `placing in the top 3%` |
| `, 5bps TC` | `under 5bps transaction costs` |
| `, 2Y OOS` | `over a 2-year out-of-sample window` |

**Width constraint reminder:** Connector words cost ~15-30 characters per bullet vs phrase-style. Plan for this — tighten elsewhere if needed. A professional sentence that fits 2 lines full is stronger than a phrase chain that fits 1 line. **Do not regress to phrase-style to save width.**

If a rewrite in sentence-style cannot fit 1 line, fit 2 lines full. Never drop connectives to hit 1-line.

**Minimum density (equally important):** A 1-line bullet should land in the **0.85–1.00 ratio zone** (roughly 90–105 chars top-level, 83–98 chars sub-bullet). Ratios below 0.85 (bullets occupying less than ~85% of a line) look visually empty and signal "nothing else to say" — treat them as red flags and add one more detail (scale, baseline, specific metric, OOS window). Example:

- ❌ Too short (ratio 0.65): "Trained an LSTM model for stock return prediction."
- ✅ Full (ratio 0.94): "Trained an LSTM model on 500 US mid-caps using 30 cross-sectional factors, achieving test IC 0.058 over 2Y OOS."

Target state for every resume: each bullet is either **1-line at 0.85–1.00** or **2-line full at 1.92–2.00**. No thin bullets, no ugly wraps.

### Step 5 — Red Flag scan

Look for:

- [ ] Vague labels: "Research", "Analysis", "Programming", "Machine Learning"
- [ ] Passive voice: "Responsible for...", "Helped with...", "Worked on..."
- [ ] Jargon masking lack of substance
- [ ] Unquantified claims: "improved significantly", "large datasets"
- [ ] Tool shopping list (all languages/frameworks with no outcomes)
- [ ] Weak GitHub link (no README or private repos)
- [ ] Excessive coursework listing
- [ ] Weak GPA (below 3.5 on 4.0 scale) shown prominently
- [ ] Summary / Objective statement (US quant resumes don't use these)
- [ ] Common clubs / volunteer work dominating the upper third
- [ ] Photo, age, marital status (US-inappropriate personal info)

Report every match with line reference.

### Step 6 — Problem Label Bank relabeling

For every weak bullet, suggest a label from this bank:

**Signal / Forecasting**
- Mean Reversion Signal, Return Forecasting, Volatility Forecasting
- Flow Prediction, Order Book Prediction, Cross-Sectional Modeling
- Factor Modeling, Regime Classification

**Pricing / Modeling**
- Option Pricing, Barrier Option Pricing, Swaption Pricing
- Volatility Surface Modeling, Convertible Bond Modeling
- Rough Volatility Modeling, Yield Curve Modeling

**Trading / Execution**
- Electronic Market Making, Basis Arbitrage, Inventory Hedging
- Execution Backtesting, Slippage Modeling, Transaction Cost Analysis
- Hedging Optimization

**Risk / Automation**
- Risk Reporting Automation, PnL Reconciliation, Portfolio Monitoring
- Data Pipeline Automation, Stress Testing, Workflow Automation

### Step 7 — Bullet rewrite template

Weak → Strong, format:

> **[Problem Label]:** [Built/Developed/Designed/Implemented] [model/tool/pipeline/strategy] for [specific problem] using [brief method], improving [metric] by [X] vs [baseline].

### Step 8 — Number-quality tiering

Tier every number in the resume:

| Tier | Types |
|------|-------|
| **Strongest** | Revenue, PnL (with context), cost savings, time savings, error reduction |
| **Strong** | Accuracy, Sharpe, IC, hit rate, RMSE↓, latency↓, runtime↓ |
| **Useful** | Data size, # assets, portfolios, users affected |
| **Weak** | "Large datasets", "significantly improved" |

If only Weak-tier numbers appear, request specific numbers from the user.

### Step 9 — Action Plan output

Final deliverable:

```
## Resume Review: [filename]

### 🟢 Strengths
- ...

### 🟡 Medium Issues
- ...

### 🔴 Critical Issues (Fix First)
- ...

### Bullet-by-Bullet Rewrites
[Section] > [Current bullet]
  → [Improved bullet]

### 1-Page Fit Check
[fits / overflow by 1 bullet / overflow by 2+]

### Next Actions (Ranked)
1. ...
2. ...
3. ...
```

## Editing checklist (self-check for the user)

- [ ] Can the reader identify the problem type from the first few words?
- [ ] Is the action visible (not team membership)?
- [ ] Is the method concise yet credible?
- [ ] Is there an outcome, improvement, or result?
- [ ] With the company name hidden, is the bullet still strong?
- [ ] Can you defend every phrase in an interview?

Any `No` triggers a rewrite.

## Related skills

| Skill | Role | When |
|-------|------|------|
| `quant-resume-review` (this) | Deterministic rubric-based audit | First pass on any resume |
| `resume-width-check` | Layout check — does each bullet fit the template? | After rewrites, before compile |
| `quant-resume-template` | LaTeX skeleton to put the rewritten bullets into | If starting fresh |
| `resume-from-project` | Generates new bullets from a project folder | When drafting from scratch |
| `resume-cn-to-en` | Converts Chinese source into quant-styled English | If source is not English |
| `quant-resume-critic` (subagent) | Independent 3-persona cold-read | Final gate |

## Final principle

> Make it easy to scan. Make it hard to ignore. Make it specific enough that the reader knows where to place you.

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

**Content red flags:**
- [ ] Vague labels: "Research", "Analysis", "Programming", "Machine Learning"
- [ ] Passive voice: "Responsible for...", "Helped with...", "Worked on..."
- [ ] Jargon masking lack of substance
- [ ] Unquantified claims: "improved significantly", "large datasets"
- [ ] Tool shopping list (all languages/frameworks with no outcomes)
- [ ] Excessive coursework listing
- [ ] Generic clubs / volunteer work dominating the upper third (ACM meetings, data science club attendance — keep only if leadership role with measurable outcome)
- [ ] Non-relevant past jobs (e.g., lifeguard from 3 years ago) unless candidate has zero experience — see Step 10
- [ ] High-school info that is **not** exceptional. Keep only: SAT 1450+/2350+, USAMO/Putnam/IMO/IOI/ISEF placement, NCAA athlete, full-ride merit scholarship, prestigious magnet school (Exeter / Harker / TJHSST etc.)
- [ ] Summary / Objective statement (US quant resumes do not use these — wastes top real estate)
- [ ] Volunteering negative info (e.g., "GPA 2.8" — better to omit than to state)

**Header / hygiene red flags:**
- [ ] Mailing address listed (creates relocation bias against you, and is privacy-leaky)
- [ ] Foreign / non-local phone number when targeting US roles (creates "candidate is overseas" bias — local Google Voice number is a cheap fix)
- [ ] Unprofessional email domain — Yahoo, Hotmail, AOL, school alias that looks juvenile (e.g., `cooldude2003@…`). Use `firstname.lastname@gmail.com` or your `.edu` address
- [ ] Photo, age, marital status, nationality (US/global-inappropriate personal info)
- [ ] Missing LinkedIn link
- [ ] Missing GitHub link (especially for quant dev / systematic roles)
- [ ] Resume saved as `.docx` instead of `.pdf` (formatting breaks across viewers)
- [ ] File named `Resume.pdf` instead of `FirstName_LastName_CompanyName_Resume.pdf` — signals mass-applying

**GPA-specific:**
- [ ] GPA shown but below the implicit cutoff for the target firm (HF/prop typically ~3.7+ on 4.0). If your number does not help you, **omit it**. Recruiters interpret "no GPA" as ambiguous; "GPA 3.2 at non-target school" as a negative signal.
- [ ] GPA shown without context when the absolute number is misleading (e.g., Tsinghua 3.5 = top 30%, but a US reader sees "3.5" and applies US grade inflation). Add `(Top 30% of major)` or `Major GPA: 3.7/4.0` to disambiguate.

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

### Step 9 — Tailoring check (job/firm-specific customization)

A generic resume is a weak resume. The same content reweighted for the target firm consistently outperforms.

Check:

- [ ] **Project ordering**: Is the most relevant project for the target role at the top of its section? (e.g., for a market-making seat, microstructure project should lead PROJECTS — not a deep-learning factor model.)
- [ ] **Bullet emphasis per section**: Do the bullets under each role highlight skills the target firm actually values? (HF systematic equities cares about IC / Sharpe / OOS discipline; prop cares about latency / C++ / order book features; bank strats cares about pricing / PDE / production delivery.)
- [ ] **Filename**: Saved as `FirstName_LastName_CompanyName_Resume.pdf` — not `Resume.pdf` or `Resume_v3_final.pdf`. Recruiters notice; it signals you tailor.
- [ ] **Borderline experience**: A non-quant past job (social media intern, RA at non-finance lab) should be kept ONLY if it maps to the target. A social media role is irrelevant for a market-making seat but relevant for a Facebook ads-data role. Apply this filter per application.
- [ ] **Citizenship / work authorization**: For US-government-adjacent firms (defense quant, Two Sigma government work, certain bank desks), one line `U.S. Citizen` or `Authorized to work in the US` near the header removes a recruiter-side filter step.

If the resume is being reviewed for a *specific* target firm, list which bullets to reorder/cut/add for that target.

### Step 10 — Acronym & jargon spell-out (recruiter readability)

The first gatekeeper is a **non-technical recruiter**. The technical interviewer reads later. Optimize the resume for the recruiter scan.

Check every bullet for first-time acronyms:

| Quant acronym | First-time spell-out |
|---|---|
| OFI | order-flow imbalance (OFI) |
| IC / ICIR | rank correlation (IC) — usually OK without spell-out for quant recruiters; spell out for non-quant |
| MDD | maximum drawdown (MDD) |
| Calmar | Calmar ratio (CAGR / MDD) — usually OK |
| TAQ | Trades-and-Quotes (TAQ) |
| PIT | point-in-time (PIT) — usually OK for quant audience |
| TSDB | time-series database (TSDB) |
| MCP | Model Context Protocol (MCP) — newer term, spell out |
| LSTM / GRU / MLP | usually OK for ML-aware recruiters |

**Rule of thumb:** Spell out the first occurrence in parentheses if the acronym is (a) project-specific, (b) newer than ~2020, or (c) outside the most common quant vocabulary. Subsequent uses can drop the expansion.

**Project-name principle:** A project called *"Continuous Deep Q-Learning with Model-Based Acceleration"* communicates nothing in 10 seconds. *"Reinforcement-Learning Bot Beating Atari Pong"* lands instantly with the same depth. Pick the version a smart non-specialist remembers.

### Step 11 — Resume hygiene (file & header polish)

Quick wins that cost no real estate:

- [ ] **Format**: PDF only. No `.docx`. No Google Docs share link.
- [ ] **Filename**: `FirstName_LastName_CompanyName_Resume.pdf` (or `..._Role_Resume.pdf` if applying to multiple roles at the same firm).
- [ ] **Header order** (top of page, centered or left-aligned): Name (large) → email → phone (only if local) → LinkedIn → GitHub → personal site (if it adds signal). Drop city/state unless it's the same metro as the target firm.
- [ ] **Email**: `firstname.lastname@gmail.com` or `firstname@university.edu`. No Yahoo / Hotmail / AOL. No `firstname123@…`.
- [ ] **LinkedIn URL**: Custom slug (e.g., `linkedin.com/in/firstname-lastname`), not the default `…/in/firstname-lastname-3a72b81/`.
- [ ] **GitHub URL**: Include even if the repo list is sparse — having one signals version-control awareness. Pin 2–3 repos with READMEs to the profile.
- [ ] **Hyperlinks**: Name, paper titles, GitHub, LinkedIn — make them clickable in the PDF.
- [ ] **Consistent date format**: `Sep 2024 -- Jun 2025` or `09/2024 -- 06/2025`, not mixed.
- [ ] **Consistent tense**: past tense for past roles, present tense (or `-ing` participles) for current.
- [ ] **No Word smart-quotes / em-dashes inconsistency**: pick one style and apply throughout.

### Step 12 — Action Plan output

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

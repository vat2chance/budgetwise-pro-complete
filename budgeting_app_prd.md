# BudgetWise Pro — Product Requirements Document (PRD)

_Last updated: August 18, 2025_  
_Target platforms: iOS, Android, Web_

---

## 1) Executive Summary

Build a user-friendly personal **and** business budgeting app that:
- Connects securely to bank/credit accounts for **real-time balances & transactions**.
- Tracks expenses at **daily/weekly/monthly/annual** cadences.
- Calculates **affordability** and **break-even points** (for individuals and businesses).
- Uses **AI advisors** to suggest cuts, explain tradeoffs, and recommend **lower-cost substitutions**.
- Generates **printable weekly/monthly reports** with built-in formulas users can reuse offline.
- Offers **monthly or yearly** subscription pricing in line with industry norms.

---

## 2) Goals & Success Metrics

### Goals
- Reduce user overspending and help them **catch up** when behind.
- Provide **clear, actionable** guidance with minimal friction.
- Support both **personal households** and **small businesses** (sole proprietors → 50 employees).

### Success Metrics (12 months post-launch)
- Activation (A1): 70% of new signups connect ≥1 financial account within 48 hours.
- Retention (R1): 35% 90-day retained subscribers.
- Outcome: Median **overspending reduced by 12%** after 90 days.
- Advisor impact: ≥60% of users accept at least one AI suggestion/month.
- Reporting: ≥50% of active users export/print at least one report per month.

---

## 3) Personas

1. **Avery (Household Manager)**  
   Wants to see if current bills fit their take-home pay and where to cut.

2. **Mel (Freelancer/Side Hustler)**  
   Needs simple income/expense tracking, quarterly tax set-asides, and breakeven by project.

3. **Sam (Small Biz Owner)**  
   Runs a café; needs cash-flow forecasts, **break-even** analysis, vendor comparisons, catch-up plans.

---

## 4) Scope

### In
- Bank connections (read-only) and optional secure re-auth for ongoing sync.
- Manual accounts (cash, envelopes, sinking funds).
- Budgeting by **frequency** (daily/weekly/monthly/annual).
- Affordability calculator & debt payoff tools.
- Business **break-even** and unit economics.
- AI Advisor (explanations, alternatives, catch-up plans).
- Reports (weekly, monthly) with embedded formulas and downloadable templates.
- Multi-entity & multi-currency (phase 2).
- Subscription billing.

### Out (v1)
- Full double-entry accounting GL.
- Payroll processing.
- Bill pay (send payments) — consider v2.

---

## 5) Key Features & Requirements

### 5.1 Account Aggregation & Data
- **FR-A1:** Connect external accounts (checking, savings, credit cards, loans) via an aggregator (e.g., **Plaid**, Finicity, MX, Truelayer depending on region).  
  **AC:** User can authenticate and see balances + 24 months transactions within 2 minutes.
- **FR-A2:** Real-time balance refresh and daily automatic sync; status badges for stale connections.  
  **AC:** Last sync timestamp visible; manual refresh available (rate limited).
- **FR-A3:** Categorization engine with rules (merchant + regex), split transactions, transfer detection.  
  **AC:** ≥85% initial auto-categorization accuracy; user can correct & “learn rule”.

### 5.2 Budgets (Personal & Business)
- **FR-B1:** Create budgets at multiple frequencies (daily/weekly/monthly/annual).  
  **AC:** Each line item stores amount + frequency; app normalizes to **monthly equivalent** for rollups.
- **FR-B2:** Envelopes/sinking funds (e.g., car maintenance, annual insurance).  
  **AC:** Each envelope has target, due date, auto-contribution, and variance.
- **FR-B3:** Income modeling: fixed, variable, seasonal; with paycheck schedules.  
  **AC:** Net pay estimator (tax bands or flat % placeholder in v1).

### 5.3 Affordability & Catch-Up
- **FR-C1 (Affordability):** Compute affordability ratios and alert when commitments exceed thresholds.  
  - **Household Rule of Thumb:**  
    - Housing ≤ 30% of net income  
    - Essentials ≤ 50%, Savings ≥ 20%, Wants ≤ 30% (configurable)
  **AC:** Dashboard badge shows “Within/Over” with % overrun.
- **FR-C2 (Catch-Up Planner):** For negative month-to-date variance, generate a step plan: defer non-essentials, reduce variable categories, negotiate bills.  
  **AC:** One-click plan with savings target, actions, and projected date to re-balance.

### 5.4 Business Break-Even & Unit Economics
- **FR-D1:** Enter **fixed costs**, **variable cost per unit**, **unit price**; compute break-even units and revenue.  
  **AC:** Show break-even chart + sensitivity (±10% price/cost).
- **FR-D2:** Product/Service SKUs with margin tracking and MoM trend.

### 5.5 AI Advisor
- **FR-E1:** Natural-language insights: “What can I cut this month?” “How do I catch up by the 25th?”  
  **AC:** Response includes **why**, **impact ($)**, and **next steps**.
- **FR-E2:** **Lower-cost substitutions** (e.g., insurance, phone plan).  
  **AC:** Show at least 2 alternatives with estimated savings and switching difficulty.
- **FR-E3:** **Explainability**: Every suggestion cites the budget lines and historical spend it used.

> **Safety/Privacy:** AI operates on **user data only**; no promotional placements in v1. Provide opt-in to enable vendor recommendations.

### 5.6 Reporting & Exports
- **FR-F1:** **Weekly** and **Monthly** PDF/CSV/Excel reports with integrated formulas.  
  **AC:** Download includes unlocked Excel formulas (see §9).
- **FR-F2:** Views: Budget vs Actual, Category Trends, Cashflow, Debt, Business P&L Lite, Unit Economics.
- **FR-F3:** Print-ready formatting (A4/Letter), logo placeholder.

### 5.7 Alerts & Notifications
- **FR-G1:** Low-balance, upcoming bills, over-budget, unusual spend, missed income.
- **FR-G2:** Digest summary (weekly).

### 5.8 Multi-Entity & Roles
- **FR-H1:** Personal + multiple businesses under one login (switcher).  
- **FR-H2:** Roles: Owner, Editor, Viewer (export only).

### 5.9 Billing
- **FR-I1:** Monthly & yearly plans; 7–14 day trial.  
- **FR-I2:** In-app purchase (mobile) + Stripe (web), proration support.

---

## 6) User Stories (Sample)

- As a user, I can connect my bank to see **real-time** balances and imported transactions.  
- As a business owner, I can enter unit price and variable cost and see my **break-even**.  
- As a user who’s behind, I can click “Create Catch-Up Plan” to get a step-by-step adjustment.  
- As an analyst, I can export a **Monthly Report** with working formulas to continue analysis.

---

## 7) UX Outline

- **Home/Dashboard:** Net position, over/under budget, upcoming bills, advisor card.  
- **Budgets:** Grid of categories; frequency chips (D/W/M/Y); envelopes.  
- **Transactions:** Feed, categorization, splits, rules.  
- **Business:** Products/Services, margins, break-even tool (with sparkline).  
- **Reports:** Weekly/Monthly; export buttons (PDF/CSV/XLSX).  
- **Advisor:** Chat-like interface + “Apply to budget” buttons.  
- **Settings:** Accounts, categories, roles, billing, data privacy.

---

## 8) Data Model (High-level)

**Users**(id, email, name, region, currency, plan, created_at)  
**Entities**(id, user_id, type: personal|business, name, currency)  
**Accounts**(id, entity_id, provider, mask, type, balance, last_sync_at)  
**Transactions**(id, account_id, date, amount, merchant, memo, category_id, is_transfer, split_group_id)  
**Categories**(id, entity_id, name, parent_id, type: income|expense|transfer)  
**Budgets**(id, entity_id, category_id, amount, frequency, start_date, envelope_id?)  
**Envelopes**(id, entity_id, name, target_amount, due_date, monthly_contribution)  
**Products**(id, entity_id, sku, name, unit_price, var_cost_per_unit)  
**Reports**(id, entity_id, period_start, period_end, type, storage_uri)  
**AdvisorLogs**(id, entity_id, prompt, suggestions_json, applied_changes_json)

---

## 9) Formulas & Calculations

### Normalization to Monthly
`monthly_equivalent = amount * factor`  
Factors: daily×30.4375, weekly×4.348, monthly×1, yearly÷12.

### Affordability (Household)
- **Savings Rate** = (Planned Savings / Net Income)  
- **Housing Ratio** = (Housing / Net Income)  
- **Essentials Ratio** = (Essentials / Net Income)  
- Flag if > user-defined thresholds.

### Business Break-Even
- **Contribution Margin (CM)** = Price − Variable Cost  
- **Break-Even Units** = Fixed Costs / CM  
- **Break-Even Revenue** = Break-Even Units × Price  
- **Margin %** = CM / Price

### Catch-Up Target (Month-to-Date)
- **Shortfall** = (Actual Spend + Remaining Essentials + Upcoming Fixed) − Income  
- Advisor proposes reductions to variable categories to close **Shortfall** by due date.

### Debt Paydown (optional v1)
- **Snowball** or **Avalanche** recommendations with projected interest saved.

---

## 10) Reports (Print-Ready & Reusable)

**Weekly Snapshot (PDF/Excel):**
- Cash on hand; Upcoming bills (7 days); Over/Under by category; Top 5 merchants.
- Excel tabs:
  - `Transactions` (live pivot ready)
  - `Budget_vs_Actual` (formulas: `SUMIFS`, `INDEX/MATCH`)
  - `CatchUp_Plan` (editable targets)

**Monthly Report (PDF/Excel):**
- Income vs Expense summary, Savings Rate, Category trends (3 months),  
  Business: P&L Lite + Break-even chart.

**Embedded Excel formulas (examples):**
```text
Budget_vs_Actual!B2 = SUMIFS(Transactions!Amount, Transactions!Category, A2, Transactions!Date, ">=start", Transactions!Date, "<=end")
CatchUp_Plan!D2 = MAX(0, Shortfall - SUM(variable_cuts))
BreakEven!B5 (Units) = Fixed_Costs / (Unit_Price - Variable_Cost)
```

---

## 11) Integrations & Architecture

- **Open Banking:** Plaid/Finicity/MX (read-only).  
- **Backend:** Node.js (NestJS or Express) or Python (FastAPI).  
- **DB:** Postgres (transactional) + Redis (caching).  
- **Data Processing:** Categorization & rules engine; background jobs (BullMQ/Celery).  
- **AI Layer:** Budget insights + suggestions. Retrieval limited to user’s entity data.  
- **Exports:** Server-side report generation (XLSX via `xlsx` or `openpyxl`; PDF via `pdf-lib` or wkhtmltopdf).  
- **Front-end:** React Native (mobile), React/Next.js (web).

---

## 12) Security, Privacy, Compliance

- OAuth-style token exchange with aggregator; **no credentials stored**.  
- **PII encryption at rest** (AES-256) and in transit (TLS 1.2+).  
- Role-based access; per-entity data isolation.  
- Data retention controls & export/delete (GDPR/CCPA compatible).  
- App store privacy labels; SOC2 readiness roadmap.  
- AI suggestions are **transparent**; no third-party sharing without consent.

---

## 13) Non-Functional Requirements (NFRs)

- **Performance:** P95 dashboard load < 2.5s with 10k transactions.  
- **Uptime:** 99.9% monthly (excluding aggregator outages).  
- **Scalability:** 100k MAU with horizontal workers.  
- **Accessibility:** WCAG 2.1 AA.  
- **Localization:** Currency + date formats; strings externalized.  
- **Offline:** Read-only cached view; queue changes to sync.

---

## 14) Analytics & Experimentation

- Funnel: Signup → Connect Bank → Create Budget → First Report → First AI Action.  
- Event schema (examples): `bank_connected`, `budget_created`, `advisor_suggestion_applied`, `report_exported`.  
- A/B tests: Advisor tone (concise vs. detailed), default budget templates, notification cadence.

---

## 15) Admin Console

- User/account search, connection health dashboard, re-categorization batch tools, refund/cancel, feature flags, audit logs.

---

## 16) Acceptance Criteria (Samples)

**AC-1 Connect Account**
- Given a new user, when they choose “Connect Bank” and complete aggregator flow, then:
  - We store an access token (server-side, encrypted).
  - We fetch balances and the last 24 months of transactions.
  - The dashboard updates within 60 seconds.

**AC-2 Create Multi-Frequency Budget**
- Given the user adds “Car Insurance” as **yearly** $1200, the app shows **$100** in the monthly rollup.

**AC-3 Break-Even**
- Given Fixed = $10,000, Price = $50, Variable = $20 → Units = 10,000 / (50−20) = **333.33** (rounded up to 334).

**AC-4 Catch-Up Plan**
- Given Month-to-date shortfall $300, the plan proposes cuts totaling ≥$300 across non-essential categories, each with rationale.

**AC-5 Reports**
- When exporting Monthly Report (Excel), the `Budget_vs_Actual` sheet contains active `SUMIFS` referencing the `Transactions` sheet.

---

## 17) API Sketch (Internal)

`POST /v1/entities` create personal/business entity  
`POST /v1/accounts/link-token` begin aggregator flow  
`GET /v1/accounts` list accounts & balances  
`GET /v1/transactions?start&end` paginated transactions  
`POST /v1/budgets` create/update a budget line  
`POST /v1/envelopes` manage sinking funds  
`POST /v1/advisor/analyze` returns suggestions (explain + impact)  
`POST /v1/reports/export` returns PDF/XLSX link  
`POST /v1/products` (business items)  
`GET /v1/breakeven?fixed&price&var` compute & return chart points

---

## 18) Roadmap

- **MVP (8–10 weeks):**  
  Accounts, categorization, multi-frequency budgets, affordability, basic reports (PDF/CSV), manual catch-up, subscription.
- **v1.1:** AI Advisor (cuts + substitutions), Excel exports with formulas, envelopes.  
- **v1.2:** Business SKUs, break-even charts, sensitivity analysis, roles.  
- **v1.3:** Multi-currency, tax set-asides, amortization/debt tools, expanded analytics.

---

## 19) Risks & Mitigations

- **Aggregator coverage/outages:** Support multiple providers; graceful degradation; manual upload.  
- **AI accuracy & trust:** Show data sources, ranges, and confidence; user controls to accept/ignore.  
- **Privacy concerns:** Clear consent; data minimization; local caching; turn AI off.  
- **Churn from complexity:** Opinionated defaults; starter templates; guided onboarding.

---

## 20) Pricing (Indicative)

- **Monthly:** $7–$12  
- **Yearly:** $60–$99 (2 months free)  
- **Tiers (later):** Personal / Business / Pro (more entities, advanced reports).

---

## 21) Name Ideas

1. **BudgetWise Pro** — clear, trustworthy, pro-ready.  
2. **Affordably** — focuses on living within means.  
3. **LedgerLift** — uplifting finances; good for SMBs.  
4. **Mintable** — modern, memorable (check trademark first).  
5. **Cashflow Coach** — emphasizes guidance/AI.  
6. **SpendSense** — insight-driven.  
7. **PennyPivot** — catchy; pivot to better habits.  
8. **BalanceBeam** — balance forward vs. obligations.  
9. **TrueNorth Budget** — directional confidence.  
10. **Breakeven** — business-savvy edge; short.  
11. **Thriftly** — savings-oriented, friendly.  
12. **ClarityCash** — transparent money picture.

---

## 22) Open Questions

- Regions for launch (impacts aggregator choice & tax assumptions)?  
- Do we include bill-negotiation partners or keep advisor fully in-house in v1?  
- Depth of business P&L (remain “lite” or add inventory COGS in v1.2)?  
- Do we support joint budgets with two primary users on one personal entity at launch?

---

### Deliverables Checklist (v1)

- [ ] Mobile apps (iOS/Android) + Web  
- [ ] Secure bank connections + manual accounts  
- [ ] Budgeting at multiple frequencies  
- [ ] Affordability and catch-up planner  
- [ ] Business break-even tool & unit economics  
- [ ] AI Advisor (cuts, substitutions, explainability)  
- [ ] Weekly/Monthly reports (PDF/CSV/Excel with formulas)  
- [ ] Subscription billing & admin console

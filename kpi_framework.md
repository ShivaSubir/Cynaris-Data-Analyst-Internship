# Week 3 — Day 5: Retail KPI Framework & Executive Narrative

**Dataset:** 500 Retail Orders (`2023–2024`) across North, South, East, and West Regions

---

## 1. Retail KPI Framework (10 KPIs — Leading vs. Lagging)

| # | KPI Name | Indicator Type | Formula | Owner | Frequency | Target |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | Total Revenue | Lagging | `SUM(revenue)` | VP of Sales | Monthly / Quarterly | >= $1,200,000 / yr |
| 2 | Total Gross Profit | Lagging | `SUM(profit)` | Finance Head | Monthly / Quarterly | >= $380,000 / yr |
| 3 | Gross Profit Margin % | Lagging | `(SUM(profit) / SUM(revenue)) * 100` | Category Manager | Monthly | >= 32.0% |
| 4 | YoY Revenue Growth % | Lagging | `((Revenue_t - Revenue_t-1) / Revenue_t-1) * 100` | Business Head | Quarterly / Annual | >= +10.0% |
| 5 | Average Order Value (AOV) | Lagging | `SUM(revenue) / DISTINCTCOUNT(order_id)` | Sales Operations Lead | Weekly / Monthly | >= $4,500 |
| 6 | Total Order Volume | Leading | `DISTINCTCOUNT(order_id)` | Demand Gen Lead | Weekly | >= 260 orders / yr |
| 7 | Units Sold per Order | Leading | `SUM(units_sold) / DISTINCTCOUNT(order_id)` | Merchandising Lead | Weekly | >= 45 units / order |
| 8 | Average Selling Price (ASP) | Leading | `SUM(revenue) / SUM(units_sold)` | Pricing Analyst | Bi-Weekly | >= $100 / unit |
| 9 | High-Margin Category Mix % | Leading | `(Furniture + Office Supplies Revenue) / Total Revenue * 100` | Product Mix Manager | Monthly | >= 40.0% |
| 10 | Regional Revenue Concentration | Leading | `Top Region Revenue / Total Revenue * 100` | Regional Sales Director | Monthly | <= 30.0% (balanced) |

---

## 2. Leading vs. Lagging Classification Rationale
* **Lagging Indicators (KPIs 1–5):** Measure historical financial outcomes after transactions close. They tell leadership *what happened* to top-line sales, profit margins, and order values.
* **Leading Indicators (KPIs 6–10):** Track real-time operational drivers—order frequency, basket size, unit pricing, category mix, and geographic spread—that predict future revenue and margin shifts early enough for teams to act.

---

## 3. 1-Page Executive KPI Narrative (Trends & Anomalies)

### Overall Revenue & Profitability
Across 500 orders in 2023–2024, the business generated **$2.29M in Total Revenue** and **$744.7K in Gross Profit**, achieving a **32.49% Gross Profit Margin** (beating the 32.0% target) and an **Average Order Value (AOV) of $4,583**.

### Category Trade-Offs (Top-Line Volume vs. Margin)
* **Electronics (`Laptop Pro 15`, `Wireless Mouse`):** Serves as the primary revenue engine (~62% of total revenue), led by high-ticket `Laptop Pro 15` orders.
* **Furniture (`Ergonomic Chair`, `Standing Desk`):** Delivers the strongest profitability (~35–38% gross margin), offsetting thinner hardware margins in Electronics.
* **Office Supplies (`Printer Paper A4`):** Drives high unit volume (80–300 units per order) at lower ticket sizes, supporting steady repeat order flow.

### Seasonal Trends & Pricing Anomalies
* **Seasonal Spikes:** Order volume and revenue peak during Q2 promotional waves (April–May) and Q1/Q4 enterprise procurement cycles, while mid-summer (July–September) shows softer order velocity.
* **Batch Pricing Dispersion:** Individual SKUs show noticeable unit price variance across batches (e.g., `Laptop Pro 15` ranges from $1,220 to $2,100; `Printer Paper A4` ranges from $8.50 to $25.00). Monitoring **ASP** alongside **Gross Profit Margin %** prevents aggressive discounting from eroding net profit.
* **Regional Distribution:** Sales remain well-balanced across **North**, **South**, **East**, and **West**, with North holding a slight lead due to higher-quantity enterprise laptop and standing desk orders.
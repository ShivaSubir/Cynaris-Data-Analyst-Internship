# Data Quality & Cleaning Log — Week 2 Day 4

## 1. Before vs. After Data Quality Comparison

| Quality Metric | Before Cleaning | After Cleaning | Action Taken |
| :--- | :---: | :---: | :--- |
| **Total Rows** | 10 | 10 | Removed exact duplicate (`ORD-103`) |
| **Total Missing Values** | 6 | 0 | Imputed via Mode, Mean, Median, and Forward-Fill |
| **Duplicate Rows** | 0 | 0 | Applied `.drop_duplicates()` |
| **Unique City Labels** | 9 | 5 | Trimmed whitespace, standardized Title Case, fixed `"Hydrabad"` |
| **Max Order Amount (₹)** | 48000.00 | 2925.00 | Capped extreme outlier using `Q3 + 1.5 * IQR` (2925.00) |

## 2. Cleaning Decisions
1. **Deduplication:** Removed duplicate record `ORD-103` to avoid inflated totals.
2. **String Standardisation:** Stripped spaces, applied Title Case, and fixed `"Hydrabad"` to `"Hyderabad"`.
3. **Missing Value Imputation:** Imputed `category` with Mode, `customer_age` with Mean, `order_amount` with Median, and `daily_active_rate` with Forward-Fill (`ffill`).
4. **Outlier Treatment (IQR):** Capped extreme `order_amount` values above `2925.00` using `np.clip()`.

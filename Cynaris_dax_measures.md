# Week 3 — Day 2: DAX Basics (`dax_measures.md`)

**Dataset Reference:** `Cynaris_week3_day1_sales_dummy` (`Order_ID`, `Order_Date`, `Region`, `Category`, `Sub_Category`, `Orders`, `Sales`, `Target`, `Profit`)

---

## 1. Filtered Measure Using `CALCULATE()`
**Purpose:** Overrides the current filter context to compute total sales specifically for the **Electronics** category.

```dax
Electronics Sales =
CALCULATE(
    SUM('Cynaris_week3_day1_sales_dummy'[Sales]),
    'Cynaris_week3_day1_sales_dummy'[Category] = "Electronics"
)
```
* **Explanation:** `CALCULATE()` evaluates `SUM(Sales)` inside a modified filter context where `Category` is set to `"Electronics"`.

---

## 2. Year-to-Date (YTD) Sales Measure Using `DATESYTD()`
**Purpose:** Computes cumulative sales from January 1st of the active year up to the latest date in the current filter context.

```dax
YTD Sales =
CALCULATE(
    SUM('Cynaris_week3_day1_sales_dummy'[Sales]),
    DATESYTD('Cynaris_week3_day1_sales_dummy'[Order_Date])
)
```
* **Explanation:** `DATESYTD()` returns a table of dates from the start of the year through the current filter context's max `Order_Date`, which `CALCULATE()` applies as a date filter.

---

## 3. Running Total Using `EARLIER()`
**Purpose:** Calculates a chronological running total of sales across `Order_Date` by comparing each row's date against all rows up to that date.

```dax
Running Total Sales =
CALCULATE(
    SUM('Cynaris_week3_day1_sales_dummy'[Sales]),
    FILTER(
        ALL('Cynaris_week3_day1_sales_dummy'),
        'Cynaris_week3_day1_sales_dummy'[Order_Date] <= EARLIER('Cynaris_week3_day1_sales_dummy'[Order_Date])
    )
)
```
* **Explanation:** Evaluated inside a calculated column's row context, `EARLIER()` retrieves `Order_Date` from the outer row context so `FILTER()` sums all rows in `ALL(...)` up to that date.

---

## 4. Calculated Column for Profit Margin %
**Purpose:** Computes the profit margin percentage for every individual order row.

```dax
Profit Margin % =
DIVIDE(
    'Cynaris_week3_day1_sales_dummy'[Profit],
    'Cynaris_week3_day1_sales_dummy'[Sales],
    0
)
```
* **Explanation:** Evaluated row by row during data refresh in row context. `DIVIDE(..., ..., 0)` safely prevents division-by-zero errors.

---

## 5. Context Transition: Row Context vs. Filter Context
* **Row Context:** Exists automatically inside calculated columns and iterator functions (`SUMX`, `FILTER`). DAX knows which specific row is being evaluated, allowing direct column references without aggregation, though it does not filter related tables automatically.
* **Filter Context:** The set of active filters applied to a visual before a measure is evaluated (from slicers, report/page filters, and visual axes/rows).
* **Context Transition:** Happens when `CALCULATE()` (or any measure) is invoked inside a row context. `CALCULATE()` converts all column values of the current row into an equivalent filter context so aggregations evaluate per row across the data model.
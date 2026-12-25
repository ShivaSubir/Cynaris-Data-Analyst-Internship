# 1-Page Data Quality Scorecard & DPDP Policy
**Dataset:** `p207_leads.csv` (12,000 rows) & `indiamart_scored_leads_5000.csv` (5,000 rows)  
**Producer:** Shivangi Subir (Cynaris Solutions) | **Consumer:** IndiaMART Noida BI & CRM  

## 1. DAMA-DMBOK Data Quality Scorecard (Overall: 95 / 100)

| Dimension | Finding | Score | Recommendation |
| :--- | :--- | :---: | :--- |
| **Completeness** | 0 nulls across all columns. | 100% | Enforce `NOT NULL` checks via Great Expectations. |
| **Uniqueness** | 100% unique `lead_id`s; 0 duplicates. | 100% | Deduplicate repeat buyers by phone/GSTIN in CRM. |
| **Validity** | Valid categories; `rfq_count` typed as text in raw schema. | 95% | Enforce `int64` casting and regex ID rules in YAML contract. |
| **Accuracy** | `response_time_hours` floored at `0.2`; `rfq_count` capped at `7`. | 92% | Log unclipped timestamps and raw RFQ counts from backend. |
| **Consistency** | Identical schema and labels across train and new leads. | 98% | Add cross-field check (`rfq_count > 0` for `Bulk quote`). |
| **Timeliness** | `created_date` missing in `p207_new_leads_to_score.csv`. | 85% | Include `created_timestamp` to track `<2 hr` SLA freshness. |

## 2. PII Classification & DPDP Act 2023 Strategy

| Column Group | Classification | PII | Masking / Tokenisation Strategy |
| :--- | :--- | :---: | :--- |
| `lead_id` (`LD0001`, `NL0001`) | Internal ID | Indirect | Keep SHA-256 salted tokenisation; restrict mapping vault via RBAC. |
| Buyer Name, Phone, Email, GSTIN | Restricted | Direct | Exclude from ML files; mask in BI (`+91-98XXXXXX12`, `r***@domain.in`). |
| `industry`, `company_size`, `enquiry_type` | Public Metadata | Non-PII | Safe for BI; enforce k-anonymity (`n >= 10`) on granular slices. |
| `response_time_hours`, `rfq_count`, `website_visits` | Operational | Non-PII | Retain for scoring; purge raw logs after 12 months per DPDP rules. |
| `lead_score`, `priority_tier` | Confidential IP | Non-PII | Read-only access for CRM sales queues; service-account write only. |

# Data Quality Report
This report documents the data quality issues identified in the source tables and the proposed actions to improve data consistency, completeness, and reliability.

## 1. Customers Table
- **Total Rows:** 310
- **Missing Emails:** 15 (Only 295 out of 310 have emails)
- **Missing Phones:** 12 (Only 298 out of 310 have phones)
- **Action:** In the `stg_customers` dbt model, we will keep these as NULLs but flag them if necessary.

### 2. Duplicate Customers
- Found multiple duplicate emails in the `customers` table.
- **Nulls:** 15 rows have a `NULL` email.
- **Case Sensitivity:** Found duplicates that only differ by case (e.g., `FUNKE...` vs `funke...`).
- **Action:** In the dbt `stg_customers` model, we will apply `LOWER(TRIM(email))` to standardize emails and group them properly.

### 3. Orders Table (Status Inconsistency)
- **Issue:** The `status` column has inconsistent casing and truncation.
- **Findings:** e.g., "completed", "COMPLE...", "Complet...".
- **Action:** In dbt, use `UPPER(status)` and trim the strings so they all match.

### 4. Order Items Table (Negative Quantities)
- **Issue:** Found 5 rows where `quantity` is negative (-1).
- **Action:** In dbt, filter out or flag these negative quantities to prevent them from skewing total revenue calculations.

### 5. Referential Integrity (Orders to Customers)
- **Check:** Looked for "orphaned" orders (orders with a `customer_id` that doesn't exist in the `customers` table).
- **Result:** 0 orphaned orders found. The foreign key relationship is intact.

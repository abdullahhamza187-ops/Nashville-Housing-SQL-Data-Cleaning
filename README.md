# Nashville Housing Data Cleaning (SQL Server)

## Project Overview
This project focuses on cleaning and transforming raw real estate transaction data from the Nashville Housing dataset (~56,000 rows) using **Microsoft SQL Server (SSMS)** to make it structured and ready for analysis.

## Key Cleaning Steps
* **Standardized Date Format:** Converted `SaleDate` from `DATETIME` to `DATE` using `ALTER TABLE`, `UPDATE`, and `CONVERT`.
* **Populated Missing Property Addresses:** Used a **Self-Join** on `ParcelID` (with `UniqueID` inequality) and `ISNULL` to fill in blank `PropertyAddress` records.
* **Split Combined Addresses into Individual Columns:**
  * Separated `PropertyAddress` into Address and City using `SUBSTRING` and `CHARINDEX`.
  * Separated `OwnerAddress` into Address, City, and State using `PARSENAME` and `REPLACE`.
* **Standardized Categorical Values:** Replaced `Y` and `N` with `Yes` and `No` in the `SoldAsVacant` column using a `CASE` statement.
* **Removed Duplicate Records:** Identified and deleted duplicate rows using a **CTE** with `ROW_NUMBER()` and `PARTITION BY`.
* **Dropped Unused Columns:** Removed redundant columns (`OwnerAddress`, `TaxDistrict`, `PropertyAddress`, `SaleDate`) using `ALTER TABLE ... DROP COLUMN`.

## Tools Used
* **Database:** Microsoft SQL Server (SQLEXPRESS)
* **IDE:** SQL Server Management Studio (SSMS)
* **Language:** T-SQL

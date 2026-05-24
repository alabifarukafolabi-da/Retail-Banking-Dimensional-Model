# Palladium Bank: Dimensional Data Architecture

**Author:** Alabi Faruk
**Role:** Data Architect / Data Analyst

## 📌 Project Summary
A robust backend data warehousing project transitioning 18 months of raw, high-latency retail banking transaction logs into a fully optimized SQL Star Schema, enabling instant executive reporting and customer churn analysis.

## 🏦 The Business Problem
Palladium Bank was running analytical reports directly on raw transaction logs. This lack of a dimensional model resulted in slow, inconsistent reporting, making it nearly impossible for the Head of Retail Banking to track customer tier upgrades, analyze fee income, or generate Branch-level Month-over-Month reports efficiently.

## 🛠️ Tools & Technologies Used
* **SQL:** DDL, Star Schema Design, Data Quality Constraints.
* **Architecture Concepts:** Slowly Changing Dimensions (SCD), ETL Pipelines, Data Partitioning.

## ⚙️ Methodology & Architecture
* **Star Schema Design:** Transitioned raw logs into a highly optimized Star Schema featuring a central `Fact_Transactions` table with an atomic grain (one row per transaction) for maximum analytical flexibility.
* **SCD Implementation:** Engineered an **SCD Type 2** strategy for the `Dim_Customer` table (utilizing `Effective_Date`, `End_Date`, and `Is_Current` flags) to meticulously track historical customer tier changes without overwriting past transaction data.
* **Performance Optimization:** Designed horizontal table partitioning by Month (`Date_SK`) to drastically reduce query latency (Partition Elimination) and conceptualized a `Fact_Monthly_Branch_Summary` aggregation table for instant dashboard loading.
* **ETL Data Quality Gates:** Authored strict schema rules to route orphan records, reject null transaction amounts, and deduplicate overlapping source system entries before they enter the data warehouse.

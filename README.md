# 🛒 Retail Data Platform: End-to-End ELT Pipeline

## 📖 Project Overview
This repository contains a complete, end-to-end Extract, Load, and Transform (ELT) data pipeline built for an online retail company. 

The goal of this project was to take a messy, transactional (OLTP) database and transform it into a clean, tested, and analytics-ready Star Schema in a Data Warehouse, enabling the business to answer critical reporting questions.

## 🏗️ Architecture
The pipeline follows a modern data stack architecture:

1. **Extract & Load (Python):** Python scripts connect to a read-only PostgreSQL source database (Supabase) and load the raw data into a local PostgreSQL Warehouse (Staging Layer).
2. **Transform (dbt):** dbt is used to clean the data, enforce data quality tests, and model the data into a Star Schema (Analytics Layer).
3. **Analyze (SQL):** The final analytics tables are queried to answer 5 key business questions.

### Data Lineage Graph
![dbt Lineage Graph](docs/architecture.png)
*(The graph above shows the flow from raw source tables, through the staging layer, and into the final Fact and Dimension tables).*

## 🛠️ Tech Stack
*   **Language:** Python 3.x
*   **Extraction & Loading:** Pandas, SQLAlchemy, psycopg2
*   **Data Warehouse:** PostgreSQL
*   **Transformation & Testing:** dbt (Data Build Tool)
*   **Version Control:** Git & GitHub

## 📂 Repository Structure
```text
retail-data-platform/
├── README.md
├── requirements.txt
├── .env.example
├── src/                         # Python scripts for Extraction & Loading
│   ├── config.py
│   ├── db.py
│   ├── extract.py
│   ├── load.py
│   ├── logger.py
│   └── main.py
├── dbt_project/                 # dbt models for Transformation
│   ├── models/
│   │   ├── staging/             # Staging models (cleaning)
│   │   └── marts/               # Star Schema (Fact & Dimensions)
│   └── dbt_project.yml
├── sql/                         # SQL scripts
│   ├── analysis_queries.sql     # The 5 business questions
│   └── warehouse_ddl.sql        # Data Definition Language
└── docs/                        # Documentation
    ├── architecture.png         # Lineage graph
    └── data_quality.md          # Data quality findings
# Retail Data Platform: End-to-End ELT Pipeline

## Project Overview

The Retail Data Platform is an end-to-end Extract, Load, and Transform (ELT) pipeline designed to demonstrate how transactional data from an online retail business can be ingested, cleaned, transformed, tested, and structured for analytical reporting.

The project takes data from a PostgreSQL-based Online Transaction Processing (OLTP) source database hosted on Supabase and loads it into a local PostgreSQL Data Warehouse. Using dbt (Data Build Tool), the raw data is transformed into a structured Star Schema that supports reliable business intelligence and analytical queries.

The primary objective is to establish a reproducible data pipeline that addresses common data quality issues in transactional datasets while maintaining clear data lineage and separation between ingestion, transformation, and analysis.

### Project Objectives

- Build a reproducible ELT pipeline using Python, PostgreSQL, and dbt.
- Extract data from a remote PostgreSQL source database.
- Load raw transactional data into a local PostgreSQL data warehouse.
- Implement a staging layer for data cleaning and standardization.
- Transform cleaned data into an analytics-ready Star Schema.
- Apply dbt data quality tests to validate the transformed data.
- Answer business questions using analytical SQL queries.

## Architecture

The platform follows a three-stage ELT architecture.

### 1. Extract and Load (Python)

Python handles data extraction and ingestion.

- Connects to the remote, read-only PostgreSQL source database hosted on Supabase.
- Extracts data from seven source tables.
- Uses Pandas and SQLAlchemy to process and load the extracted datasets.
- Loads the raw data into the local PostgreSQL warehouse.

### 2. Transform (dbt)

dbt manages data transformation, modeling, and testing.

- Creates staging models to standardize and clean source data.
- Applies data quality rules to address inconsistencies.
- Builds fact and dimension tables.
- Generates surrogate keys for dimensional modeling.
- Executes data quality tests to validate the resulting models.

### 3. Analyze (SQL)

The analytics layer provides structured datasets for business reporting.

- Queries the final fact and dimension tables.
- Answers five predefined business questions.
- Provides a foundation for downstream reporting and visualization tools.

### Data Lineage

The dbt lineage graph illustrates the dependencies between source tables, staging models, and final analytical models.

![dbt Lineage Graph](docs/architecture.png)

## Technology Stack

| Component | Technology | Purpose |
|---|---|---|
| Programming Language | Python 3.x | Pipeline orchestration and ingestion |
| Data Processing | Pandas | Dataset processing |
| Database Connectivity | SQLAlchemy, psycopg2 | PostgreSQL connections |
| Source Database | PostgreSQL (Supabase) | Transactional data source |
| Data Warehouse | PostgreSQL | Local analytical warehouse |
| Transformation | dbt Core | Data modeling and transformation |
| Data Quality | dbt Tests | Data validation |
| Query Language | SQL | Analytical queries |
| Version Control | Git and GitHub | Source code management |

## Repository Structure

```text
retail-data-platform/
│
├── dbt_project/
│   ├── models/
│   │   ├── staging/
│   │   │   └── ...
│   │   └── marts/
│   │       └── ...
│   ├── tests/
│   ├── macros/
│   ├── dbt_project.yml
│   └── ...
│
├── docs/
│   ├── architecture.png
│   └── data_quality.md
│
├── logs/
│   └── pipeline.log
│
├── sql/
│   └── analysis_queries.sql
│
├── src/
│   └── main.py
│
├── .env.example
├── .gitignore
├── requirements.txt
└── README.md
```

**Note:** The structure above represents the documented project organization. Adjust individual filenames and directories to match the actual repository.

## Reproducibility and Setup Instructions

The following instructions describe how to reproduce the pipeline on a local development machine.

### Prerequisites

Ensure the following software is installed:

| Requirement | Version |
|---|---|
| Python | 3.8 or later |
| PostgreSQL | Compatible with the installed dbt adapter |
| Git | Latest stable version |
| dbt-postgres | Compatible version |

You will also need:

- Access to the source PostgreSQL database hosted on Supabase.
- The appropriate read-only database credentials.
- A local PostgreSQL installation.
- The ability to create databases and schemas locally.

### Step 1: Clone the Repository

Clone the project and navigate into its directory.

```bash
git clone https://github.com/OdeyDivine/retail-data-platform.git

cd retail-data-platform
```

### Step 2: Create a Python Virtual Environment

Create an isolated Python environment to manage project dependencies.

```bash
python -m venv .venv
```

Activate the environment.

**Windows (Command Prompt):**

```cmd
.venv\Scripts\activate
```

**Windows (PowerShell):**

```powershell
.venv\Scripts\Activate.ps1
```

**macOS/Linux:**

```bash
source .venv/bin/activate
```

Install the required dependencies.

```bash
pip install -r requirements.txt
```

### Step 3: Configure Environment Variables

Create a local `.env` file using the provided example.

**Windows:**

```cmd
copy .env.example .env
```

**macOS/Linux:**

```bash
cp .env.example .env
```

Open `.env` and provide the required database connection details.

For example:

```env
SOURCE_DB_HOST=your_supabase_host
SOURCE_DB_PORT=5432
SOURCE_DB_NAME=your_source_database
SOURCE_DB_USER=your_readonly_username
SOURCE_DB_PASSWORD=your_source_password

TARGET_DB_HOST=localhost
TARGET_DB_PORT=5432
TARGET_DB_NAME=retail_dw
TARGET_DB_USER=postgres
TARGET_DB_PASSWORD=your_local_password
```

**Important:**

- Replace the placeholder values with your actual database credentials.
- Never commit `.env` to version control.
- Ensure `.env` is included in `.gitignore`.
- Use read-only credentials for the source database.
- Do not expose database passwords, connection strings, or other secrets in logs or documentation.

The environment variable names above are illustrative. Use the exact variable names expected by the project's Python configuration.

### Step 4: Create the Local Data Warehouse

Open PostgreSQL through pgAdmin or the PostgreSQL command-line interface.

Create an empty database named:

```sql
CREATE DATABASE retail_dw;
```

Verify that the database exists and that your configured local database user has the necessary permissions.

### Step 5: Execute the Extract and Load Pipeline

With the virtual environment activated and environment variables configured, execute the ingestion pipeline from the repository root.

```bash
python -m src.main
```

The pipeline should:

1. Establish a connection to the source PostgreSQL database.
2. Extract the seven source tables.
3. Process the extracted datasets.
4. Load the raw data into the local PostgreSQL warehouse.
5. Record execution information in the pipeline logs.

Check the execution logs:

```text
logs/pipeline.log
```

Verify that all seven source tables have been successfully loaded before proceeding to dbt transformations.

### Step 6: Configure dbt

Install the PostgreSQL adapter if it is not already included in the project dependencies.

```bash
pip install dbt-postgres
```

Verify the installation:

```bash
dbt --version
```

Configure your dbt connection profile.

The `profiles.yml` file is generally located in:

**Windows:**

```text
C:\Users\YourName\.dbt\profiles.yml
```

**macOS/Linux:**

```text
~/.dbt/profiles.yml
```

Create the directory if it does not exist.

Use the following configuration, ensuring that the profile name matches the `profile` value defined in `dbt_project.yml`.

```yaml
dbt_project:
  target: dev

  outputs:
    dev:
      type: postgres
      host: localhost
      user: postgres
      password: your_local_password
      port: 5432
      dbname: retail_dw
      schema: public
      threads: 4
```

**Security note:** Keep your local database password out of version control. For shared environments, use environment variable references in the dbt profile.

Validate the connection from inside the dbt project directory:

```bash
cd dbt_project

dbt debug
```

A successful `dbt debug` confirms that dbt can locate the project profile and establish the configured database connection.

### Step 7: Execute dbt Transformations

Once the connection has been validated, execute the transformation models.

Run the models:

```bash
dbt run
```

Execute the configured data quality tests:

```bash
dbt test
```

For a combined execution of models and tests, use:

```bash
dbt build
```

The transformations should produce the staging models and final analytical tables defined in the project.

### Step 8: Execute Analytical SQL Queries

The project includes five predefined business analysis queries located at:

```text
sql/analysis_queries.sql
```

Open the file in pgAdmin or another PostgreSQL-compatible SQL client.

Connect to the `retail_dw` database and execute the queries against the appropriate analytics schema.

These queries demonstrate how the transformed warehouse can support business reporting and decision-making.

## Data Quality and Modeling Decisions

### Data Quality Challenges

The original transactional dataset contained several data quality issues that required attention before analytical modeling.

| Data Quality Issue | Treatment |
|---|---|
| Missing customer email addresses | Standardized and handled according to the staging model's null-handling rules |
| Duplicate records | Identified and addressed using deduplication logic |
| Inconsistent text casing | Standardized for consistency |
| Negative order item quantities | Identified and handled using the project's data quality rules |

These transformations are implemented within the dbt staging models.

For a detailed explanation of the identified issues, cleaning rules, and their treatment, refer to:

`docs/data_quality.md`

### Dimensional Modeling: Star Schema

The analytics layer uses a Star Schema to organize transactional data into fact and dimension tables.

**Fact Table**

`fact_order_items`

Contains order-level item transactions and measurable business metrics. It serves as the central table for analytical queries.

**Dimension Tables**

| Dimension | Description |
|---|---|
| `dim_customers` | Customer attributes and descriptive information |
| `dim_products` | Product attributes and classifications |
| `dim_dates` | Date-related attributes for time-based analysis |

Surrogate keys are generated to provide stable identifiers for dimensional records and establish relationships between fact and dimension tables.

This design improves analytical query organization, simplifies joins, and supports reporting across customers, products, and time.

## Data Quality Testing

Data validation is performed using dbt tests.

Depending on the model configuration, these tests can validate:

- Uniqueness of primary and surrogate keys.
- Non-null constraints on required columns.
- Referential integrity between fact and dimension tables.
- Accepted values for defined categorical fields.
- Consistency of transformed datasets.

Execute the tests using:

```bash
dbt test
```

Review the test output to identify failed assertions and investigate any data quality issues before using the analytics tables.

## Pipeline Execution Order

For a successful reproduction, execute the pipeline in the following order:

```text
Supabase PostgreSQL Source
          |
          v
     Python Extraction
          |
          v
     Python Loading
          |
          v
  Local PostgreSQL Warehouse
          |
          v
      dbt Staging
          |
          v
   dbt Transformations
          |
          v
      Star Schema
          |
          v
    dbt Data Tests
          |
          v
    SQL Analysis
```

Each stage depends on the successful completion of the preceding stage.

## Troubleshooting

| Problem | Possible Cause | Recommended Action |
|---|---|---|
| Source database connection failure | Incorrect credentials or network restrictions | Verify Supabase connection details and network access |
| Python module not found | Dependencies not installed in the active environment | Activate `.venv` and reinstall requirements |
| Database does not exist | Local warehouse has not been created | Create `retail_dw` in PostgreSQL |
| dbt profile not found | Incorrect profile location or name | Verify `profiles.yml` and `dbt_project.yml` |
| dbt connection failure | Incorrect credentials or PostgreSQL configuration | Run `dbt debug` and inspect the connection settings |
| dbt test failures | Data quality constraints not satisfied | Inspect failed tests and review the relevant models |
| Missing staging tables | Ingestion pipeline did not complete successfully | Review `logs/pipeline.log` and rerun ingestion if appropriate |

## Reproducibility Considerations

To ensure consistent execution across development environments:

1. Install dependencies from `requirements.txt`.
2. Keep database credentials in local environment files rather than source code.
3. Use the same source dataset and compatible database versions when comparing results.
4. Execute ingestion before running dbt transformations.
5. Run dbt tests after building the models.
6. Review execution logs and test results to identify failures.
7. Keep transformation logic and SQL analysis queries under version control.

For stronger reproducibility, dependency versions should be pinned, and the project should document the source dataset version or extraction date.

## Future Improvements

Potential extensions to the platform include:

- Containerizing the pipeline with Docker and Docker Compose.
- Introducing Apache Airflow or another orchestration tool for scheduled execution.
- Implementing incremental dbt models for larger datasets.
- Adding automated testing and deployment through GitHub Actions.
- Integrating a business intelligence platform such as Power BI.
- Implementing pipeline monitoring and failure notifications.
- Adding data freshness checks and automated documentation generation.

## Conclusion

The Retail Data Platform demonstrates the implementation of a practical ELT workflow, from extracting transactional data from a remote PostgreSQL database to producing a structured, tested, and analytics-ready data warehouse.

By combining Python for ingestion, PostgreSQL for storage, dbt for transformation and testing, and SQL for analysis, the project establishes a modular foundation for reliable analytical workloads.

More importantly, the project emphasizes reproducibility, data quality, and data lineage as essential components of building maintainable data engineering solutions.

## GitHub

GitHub: https://github.com/OdeyDivine

Project Repository: https://github.com/OdeyDivine/retail-data-platform
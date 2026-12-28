# Airbnb Data Engineering Project | AWS + Snowflake + dbt

An end-to-end data engineering project that demonstrates how Airbnb data can be ingested, transformed, tested, and organized into analytics-ready datasets using **AWS, Snowflake, and dbt Core**.

The project follows a modern data transformation workflow with Bronze, Silver, and Gold layers to improve data organization, maintainability, and analytical usability.

## Project Overview

This project focuses on building a scalable data transformation pipeline using Airbnb datasets.

The workflow covers:
- Data ingestion and storage using AWS services.
- Data warehousing and transformation using Snowflake.
- SQL-based transformations using dbt Core.
- Incremental models and snapshot-based historical tracking.
- Reusable Jinja macros and automated data testing.
- Analytics-ready datasets using dimensional modelling concepts.

## Architecture

```text
          Airbnb Source Data
                  |
                  v
               AWS S3
                  |
                  v
              Snowflake
                  |
                  v
            BRONZE Layer
             (Raw Data)
                  |
                  v
            SILVER Layer
       (Cleaned & Transformed)
                  |
                  v
             GOLD Layer
       (Business-Ready Models)
                  |
                  v
        Analytics & Reporting
```

## Technologies Used

| Technology | Purpose |
|---|---|
| AWS S3 | Cloud storage for source data |
| Snowflake | Cloud data warehouse |
| dbt Core | Data transformation and modelling |
| SQL | Data transformation and querying |
| Python | Development environment and supporting workflows |
| Jinja | Dynamic and reusable SQL generation |
| Git & GitHub | Version control and project management |

## Project Structure

```text
airbnb_aws_dbt_snowflake/
│
├── airbnb_aws_dbt_snowflake_project/
│   ├── analyses/
│   ├── macros/
│   ├── models/
│   │   ├── bronze/
│   │   ├── silver/
│   │   └── gold/
│   ├── snapshots/
│   ├── tests/
│   ├── dbt_project.yml
│   └── exampleprofile.yml
│
├── pyproject.toml
├── uv.lock
└── README.md
```

## Data Transformation Workflow

### 1. Bronze Layer
- Loads raw Airbnb source data into Snowflake.
- Maintains the initial structure of source datasets.
- Acts as the foundation for downstream transformations.

### 2. Silver Layer
- Cleans and transforms raw data.
- Applies data type conversions and standardization.
- Implements reusable SQL transformations.
- Uses incremental processing where applicable.

### 3. Gold Layer
- Builds analytics-ready datasets.
- Combines relevant transformed datasets.
- Organizes data for business reporting and analysis.

## dbt Features Implemented

- **Models:** Modular SQL transformations across multiple layers.
- **Incremental Models:** Processes new or changed records instead of rebuilding entire datasets where configured.
- **Snapshots:** Tracks historical changes in source records.
- **Macros:** Reusable Jinja-based SQL logic.
- **Tests:** Implements data quality checks.
- **Documentation:** Organizes models and project configuration.

## Setup and Execution

### Prerequisites
- Python
- Git
- Snowflake account
- dbt Core
- dbt Snowflake adapter

### 1. Clone the repository

```bash
git clone https://github.com/dhanushraaj2506/Airbnb-AWS-Snowflake-DBT.git
```

### 2. Navigate to the dbt project

```bash
cd Airbnb-AWS-Snowflake-DBT/airbnb_aws_dbt_snowflake_project
```

### 3. Install dbt dependencies

```bash
pip install dbt-core dbt-snowflake
```

### 4. Configure Snowflake connection

Create your `profiles.yml` file in the dbt configuration directory:

```text
~/.dbt/profiles.yml
```

Use `exampleprofile.yml` in the repository as a reference.

Update your Snowflake account, username, password, warehouse, database, and schema details. Never commit actual credentials to GitHub.

### 5. Verify the connection

```bash
dbt debug
```

### 6. Install dbt packages

```bash
dbt deps
```

### 7. Run dbt models

```bash
dbt run
```

### 8. Execute data quality tests

```bash
dbt test
```

### 9. Generate documentation

```bash
dbt docs generate
dbt docs serve
```

## Key Learning Outcomes

- Understanding modern data engineering architecture.
- Building layered data transformation workflows.
- Working with Snowflake as a cloud data warehouse.
- Developing modular and reusable dbt models.
- Implementing incremental transformations and snapshots.
- Applying data quality testing and SQL optimization concepts.
- Managing projects using Git and GitHub.

## Future Enhancements

- Implement automated orchestration using Apache Airflow or AWS Step Functions.
- Add CI/CD integration using GitHub Actions.
- Expand data quality monitoring.
- Build interactive dashboards using Power BI or Tableau.

## Author

**Dhanush Raaj B**

Data Engineer | AWS | Snowflake | dbt | Python | SQL | PySpark

GitHub: [dhanushraaj2506](https://github.com/dhanushraaj2506)

---

*This project is developed for learning and demonstrating modern data engineering concepts using AWS, Snowflake, and dbt.*

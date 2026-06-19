\# Enterprise Databricks ETL \& Analytics Pipeline



\## Overview

Built an end-to-end ETL pipeline in Databricks using Bronze-Silver-Gold architecture.



\## Architecture



Raw CSV Files

→ Bronze Layer

→ Silver Layer

→ Gold Layer

→ Dashboard Reporting



\## Features



\- Bronze ingestion using Delta Lake

\- Silver transformations with CASE WHEN

\- IF/ELSE business rules

\- CONCAT-based business keys

\- Revenue calculations

\- Gold KPI tables

\- Interactive dashboards



\## Technologies



\- Databricks

\- Spark SQL

\- PySpark

\- Delta Lake

\- SQL Analytics



\## Tables



\### Bronze

\- bronze\_customers

\- bronze\_orders



\### Silver

\- silver\_customer\_orders



\### Gold

\- gold\_sales\_summary

\- gold\_customer\_summary

\- gold\_product\_summary

\- gold\_country\_revenue

\- gold\_top\_customers


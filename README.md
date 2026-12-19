# E-commerce Medallion Data Engineering Pipeline

An end-to-end E-commerce Data Engineering project built using Databricks, Apache Spark, Spark SQL, Delta Lake and Apache Airflow.

## Project Overview

This project processes E-commerce data from five CSV datasets and transforms raw data into structured, business-ready information using the Medallion Architecture.

The pipeline implements Bronze, Silver and Gold layers, with Apache Airflow used to orchestrate Databricks Job execution.

## Architecture

CSV Files → Databricks Volume → Bronze → Silver → Gold → Data Quality Validation

Apache Airflow manages the execution order of the Databricks Jobs.

## Technologies Used

- Databricks Free Edition
- Apache Spark
- PySpark
- Spark SQL
- Delta Lake
- Apache Airflow
- Python
- SQL
- Git and GitHub

## Source Datasets

The project uses five E-commerce CSV files:

1. Customers
2. Orders
3. Order Items
4. Products
5. Returns

## Medallion Architecture

### Bronze Layer

- Reads the source CSV files from a Databricks Unity Catalog Volume.
- Stores the ingested data as Bronze Delta tables.
- Preserves the source data for downstream processing.

### Silver Layer

- Cleans and standardizes the ingested data.
- Handles missing and inconsistent values.
- Converts columns into appropriate data types.
- Creates cleaned Silver Delta tables.

### Gold Layer

- Joins the cleaned Silver tables.
- Calculates sales and revenue metrics.
- Creates business analytics tables for reporting.

### Data Quality Validation

- Checks record counts.
- Validates duplicate records.
- Checks missing values.
- Performs data consistency and referential integrity checks.

## Apache Airflow Orchestration

Apache Airflow is used to coordinate the execution of Databricks Jobs.

The intended execution sequence is:

1. Bronze Ingestion
2. Silver Cleaning
3. Gold Analytics
4. Data Quality Validation

Each stage runs after its upstream stage succeeds.

## Repository Structure

- `databricks/notebooks/` – Databricks notebook source files.
- `airflow/dags/` – Airflow DAG source code.
- `screenshots/` – Evidence of project execution.
- `docs/` – Project architecture documentation.

## Execution Steps

1. Upload the five CSV datasets to the configured Databricks Unity Catalog Volume.
2. Configure the Databricks notebooks and Jobs.
3. Configure the Databricks connection in Apache Airflow.
4. Add the actual Databricks Job IDs to the Airflow DAG.
5. Trigger the Airflow DAG.
6. Monitor execution and validate the resulting Delta tables.

## Project Screenshots

Execution screenshots are available in the `screenshots/` directory.

## Learning Outcomes

Through this project, I practised:

- Building a multi-layer ETL pipeline.
- Working with Spark SQL and Delta tables.
- Implementing Medallion Architecture.
- Creating business analytics using SQL joins and aggregations.
- Orchestrating data pipelines using Apache Airflow.
- Performing data quality validation.

## Author

Kalisetty Praveen

GitHub: https://github.com/KalisettyPraveen
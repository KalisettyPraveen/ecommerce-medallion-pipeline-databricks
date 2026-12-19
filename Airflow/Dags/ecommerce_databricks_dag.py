
from datetime import datetime, timedelta

from airflow import DAG
from airflow.providers.databricks.operators.databricks import (
    DatabricksRunNowOperator
)

default_args = {
    "owner": "praveen",
    "retries": 2,
    "retry_delay": timedelta(minutes=2),
}

with DAG(
    dag_id="ecommerce_databricks_pipeline",
    default_args=default_args,
    start_date=datetime(2026, 12, 10),
    schedule=None,
    catchup=False,
    tags=["ecommerce", "databricks", "pyspark", "etl"],
) as dag:

    run_databricks_pipeline = DatabricksRunNowOperator(
        task_id="run_complete_pipeline",
        databricks_conn_id="databricks_default",
        job_id=911758106598161,
    )

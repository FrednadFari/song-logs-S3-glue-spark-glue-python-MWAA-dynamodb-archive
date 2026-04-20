# AWS ETL Pipeline with Airflow, Glue (PySpark), Python & DynamoDB

## Project Overview

This project demonstrates a production-style ETL data pipeline built with modern AWS data engineering tools.

The pipeline orchestrates data movement from raw CSV files stored in Amazon S3, transforms the data using AWS Glue with PySpark, loads processed results into Amazon DynamoDB, and manages workflow execution with Apache Airflow.

## Tech Stack

* Apache Airflow
* AWS Glue
* PySpark
* Python
* Amazon S3
* Amazon DynamoDB
* Docker
* Git / GitHub

## Architecture

Raw CSV Files -> Amazon S3 -> Airflow DAG -> AWS Glue PySpark Job -> Processed Data in S3 -> AWS Glue Python Job -> DynamoDB Final Tables

## Pipeline Workflow

### 1. Validate Incoming Files

Airflow checks whether required source files are available.

### 2. Trigger Spark Job

AWS Glue PySpark job:

* Reads CSV files from S3
* Cleans and transforms data
* Joins datasets
* Calculates KPIs
* Writes transformed output back to S3

### 3. Trigger Python Job

AWS Glue Python job:

* Reads transformed output
* Loads final reporting data into DynamoDB

### 4. Archive Files

Processed raw files are moved to an archive location.

## Example KPIs Generated

* Total song listens
* Unique users
* Average listening time
* Top songs by genre
* Daily metrics

## Repository Structure

```bash
├── dags/
│   └── process-songs-metrics.py
├── glue-pyspark.py
├── glue-python.py
├── local-docker-developments.sh
├── requirements.txt
└── README.md
```

## Local Development

Tested locally using:

* Docker AWS Glue libraries
* Native PySpark setup
* Airflow Docker environment

## Skills Demonstrated

* ETL pipeline design
* Apache Airflow orchestration
* PySpark transformations
* AWS Glue jobs
* S3 integration
* DynamoDB ingestion
* Workflow automation

## Future Improvements

* CloudWatch monitoring
* Retry alerts
* Partitioned outputs
* CI/CD deployment
* Terraform infrastructure

## Author

Fardis

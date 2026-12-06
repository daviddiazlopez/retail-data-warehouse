# Retail Data Warehouse & Business Intelligence

Design and implementation of a retail data warehouse using PostgreSQL and Pentaho, covering dimensional modelling, data integration, ETL pipelines and multidimensional OLAP analysis.

## Overview

This project develops a data warehouse for Bendalay, a fictional textile retail company, to support data analysis and business decision-making.

The system integrates sales data from 2016 to 2020 with geographical metadata, providing a unified structure for multidimensional analysis.

## Business Objectives

- Analyse sales by product, category and supplier.
- Identify geographical and temporal sales trends.
- Evaluate promotional campaigns and referral sources.
- Analyse customer purchasing patterns.
- Compare sales across different sales channels.

## Data Architecture

The data warehouse follows a dimensional star schema consisting of a central sales fact table and seven dimensions:

- Time
- Geography
- Customer
- Product
- Supplier
- Sales Channel
- Promotion

The relational schema is implemented in PostgreSQL.

<p align="center">
  <img src="images/star_schema.webp" width="800" alt="Data Warehouse Star Schema">
</p>

## ETL Pipeline

The ETL pipelines were developed using Pentaho Data Integration (Kettle) and cover the following stages:

- Data extraction from XML and CSV files.
- Data cleaning and missing-value handling.
- Data standardisation and deduplication.
- Data enrichment using World Bank geographical metadata.
- Dimension table loading.
- Foreign key resolution and fact table loading.

### Dimension Loading

The dimension transformation processes the source data and populates the seven dimension tables through independent transformation branches.

<p align="center">
  <img src="images/dimensions_etl.webp" width="900" alt="Pentaho Dimension Loading Pipeline">
</p>

### Fact Table Loading

The fact transformation retrieves the corresponding dimension keys and loads the processed sales records into the central fact table.

Both transformations are coordinated through a Pentaho orchestration job.

## OLAP & Business Intelligence

A multidimensional OLAP cube was developed using Pentaho Schema Workbench, enabling sales analysis across different dimensions and hierarchical levels.

The cube supports multidimensional queries and analytical operations such as filtering, slicing, aggregation and drill-down.

## Technologies

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=flat&logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=flat)
![Pentaho](https://img.shields.io/badge/Pentaho-005571?style=flat)
![OLAP](https://img.shields.io/badge/OLAP-3498DB?style=flat)
![XML](https://img.shields.io/badge/XML-E34F26?style=flat)
![CSV](https://img.shields.io/badge/CSV-217346?style=flat)

## Repository Structure

```text
retail-data-warehouse/
├── data/       # Source datasets and geographical metadata
├── sql/        # PostgreSQL database schema
├── etl/        # Pentaho transformations and orchestration job
├── olap/       # Multidimensional cube configuration
├── docs/       # Project documentation
├── images/     # Architecture and pipeline visualisations
├── SETUP.md    # Local configuration and execution instructions
└── README.md
```

## Setup

For installation, database configuration and ETL execution instructions, see [SETUP.md](SETUP.md).

## Academic Context

Developed as a collaborative project for the **Data Warehousing & Data Mining** course during my BSc in Computer Science at the University of Santiago de Compostela (USC), 2024.

## Contributors

- David Díaz López
- Marta Ceán Romero
- Andrés Lillo Ortiz
- Pablo Lobato Rey

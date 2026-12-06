# Local Setup

## Prerequisites

- PostgreSQL
- Pentaho Data Integration (Kettle)
- Pentaho Schema Workbench
- Compatible Java installation

## 1. Clone the Repository

```bash
git clone https://github.com/daviddiazlopez/retail-data-warehouse.git
cd retail-data-warehouse
```

## 2. Configure the Data Sources

Ensure that the source files are located in the corresponding directories:

- `data/xml/`: Yearly Bendalay XML datasets.
- `data/Metadata_Country.csv`: Geographical metadata.

## 3. Configure PostgreSQL

Create a PostgreSQL database named `bendalay`:

```sql
CREATE DATABASE bendalay;
```

Execute `sql/create_schema.sql` against the newly created database
to initialise the fact and dimension tables.

## 4. Configure Pentaho

Add the following properties to `~/.kettle/kettle.properties`:

```properties
PROJECT_ROOT=/absolute/path/to/retail-data-warehouse

DB_HOST=localhost
DB_PORT=5432
DB_NAME=bendalay
DB_USER=your_local_user
DB_PASSWORD=your_local_password
```

Adjust the values according to your local environment.
Keep database credentials outside the repository.

Restart Pentaho Data Integration to load the configuration.

## 5. Execute the ETL Pipeline

1. Open Pentaho Data Integration (Spoon).
2. Open `etl/etl_job.kjb`.
3. Verify the database connection and input paths.
4. Execute the job.

The job coordinates the execution of the two transformations:

- `dimensions_transformation.ktr`: Data extraction, transformation
  and dimension table loading.
- `facts_transformation.ktr`: Dimension key resolution and fact
  table loading.

If using the optional intermediate CSV workflow, create a `tmp/`
directory in the repository root.

## 6. Configure the OLAP Cube

1. Open Pentaho Schema Workbench.
2. Configure the connection to the PostgreSQL database.
3. Open `olap/bendalay_cube.xml`.
4. Publish the schema to Pentaho Server for multidimensional analysis.

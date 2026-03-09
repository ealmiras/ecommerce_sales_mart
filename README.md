# E-Commerce Sales Mart (dbt + BigQuery)

This project demonstrates how to build a modern analytics data model using **dbt** and **BigQuery**.

The goal of the project is to transform raw e-commerce transaction data into an **analytics-ready star schema** for reporting and dashboards.

The pipeline models **orders, returns, products, and historical pricebooks**, and produces a fact table suitable for BI tools such as **Power BI**.

**Live documentation: https://ealmiras.github.io/ecommerce_sales_mart/**

---

# Architecture

The project follows a layered data modeling approach commonly used in analytics engineering.

```
Raw Data → Staging → Intermediate → Marts → BI
```

### Raw layer

External input tables:

* orders
* returns
* products
* pricebook

For demonstration purposes, these tables are bootstrapped using **dbt seeds**, but they are modeled as **sources** to mimic a realistic external ingestion pipeline.

---

### Staging layer

Staging models standardize the raw inputs:

```
stg_orders
stg_returns
stg_products
stg_pricebook
```

Responsibilities:

* type casting
* column standardization
* basic data cleaning

No business logic is applied in this layer.

---

### Intermediate layer

The intermediate layer contains reusable business logic.

```
int_pricebook_validity
```

This model converts historical pricebook updates into **validity intervals**:

```
product_id
valid_from
valid_to
price
```

This allows transactions to be matched with the **correct historical price** using temporal joins.

---

### Mart layer

The mart layer provides analytics-ready tables.

Dimensions:

```
dim_product
dim_channel
dim_date
```

Fact table:

```
fct_order_lines
```

`fct_order_lines` combines orders and returns into a unified transaction table and enriches them with the appropriate historical pricebook value.

---

# Lineage

The transformation pipeline is fully documented with dbt.

Lineage graph:

![alt text](lineage_graph.png)

The project also includes a dbt **exposure** representing a BI dashboard consuming the mart tables.

---

# Key dbt Features Used

This project demonstrates several important dbt capabilities:

* Sources (`source()`)
* Seeds for demo data
* Staging / intermediate / mart layers
* Incremental fact models
* Data tests
* Source freshness checks
* Documentation generation
* Exposures for BI assets
* Lineage graph

---

# Example Data Model

Fact table:

```
fct_order_lines
```

Columns include:

* order_line_key
* transaction_date
* product_id
* sales_channel
* net_qty
* net_revenue
* margin_eur
* pricebook_price

Returns are represented as **negative quantities**, allowing easy net calculations.

---

# Running the Project

### 1. Clone the repository

```
git clone https://github.com/yourusername/dbt-ecommerce-sales-mart.git
cd dbt-ecommerce-sales-mart
```

### 2. Install dependencies

```
pip install dbt-bigquery
```

### 3. Configure your dbt profile

Set up your BigQuery credentials in:

```
~/.dbt/profiles.yml
```

### 4. Load demo data

```
dbt seed
```

### 5. Build models

```
dbt run
```

### 6. Run tests

```
dbt test
```

### 7. Generate documentation

```
dbt docs generate
dbt docs serve
```

---

# Documentation

Project documentation and lineage graphs can be viewed locally using:

```
dbt docs serve
```

The documentation site includes:

* model descriptions
* column metadata
* test results
* lineage graphs
* exposure relationships

---

# Technologies Used

* **dbt**
* **BigQuery**
* **SQL**
* **Git / GitHub**

---

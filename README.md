# Advertising Data DBT Project

## Overview
This is a **dbt project** for transforming social media advertising data from Kaggle.  
The goal is to process raw data into **staging views**, ready for analytics and future marts/fact tables.

**Dataset:**  
[Social Media Advertisement Performance (Kaggle)](https://www.kaggle.com/datasets/alperenmyung/social-media-advertisement-performance)

---

## Current Progress
- **Raw sources** loaded into Snowflake and defined in `src.yml`  
- **Staging layer**:
  - Renamed columns for consistency
  - Added technical flags (e.g., `weekend_flag`)
  - Materialized as **views**
- **Marts/facts layer** is planned for metrics and aggregations

---

## Current Project Structure
```bash
models/
├── staging/ # Cleaned, standardized views
├── marts/ # Fact/dim tables (planned)
seeds/ # Static data like holidays (optional)
snapshots/ # Historical data tracking
dbt_project.yml # Configuration
```bash
---


## Next Steps
- Build **dimension tables** (dim_users, dim_ads, dim_campaigns)  
- Build **fact tables** (fct_ad_events) with metrics campaign performance  
- Add **business-level tests** and further analyses  

---

## Running the Project

```bash
# Load seed data
dbt seed --full-refresh

# Run all models
dbt run

# Run tests
dbt test

# Generate docs
dbt docs generate
dbt docs serve
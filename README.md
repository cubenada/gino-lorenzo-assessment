# Gino's Pizza assessment dbt project

## Project Structure

- **models/**: dbt models (SQL transformations)
- **profiles.yml**: dbt connection profiles
- **requirements.txt**: Python dependencies
- **dbt_project.yml**: dbt main configuration
- **packages.yml**: dbt packages used

## Modeling Strategy

The project modeling follows a layered approach:

> **staging** > **marts**

This structure ensures data quality, reusability, and clarity at each transformation step.


## Setup & Installation

### Profiles Configuration

- The `profiles.yml` file defines connection details for Snowflake.

---

## Step-by-Step: Running dbt

### 1. Install requirements

```bash
pip install -r requirements.txt
```

### 2. Install dbt packages

```bash
dbt deps
```

### 3. Run dbt commands

```bash
dbt debug
dbt build -s path/to/your/model
```

- Use `--target` if you want to override the default target

---

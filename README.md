# Metadata-Driven File Ingestion Pipeline in Microsoft Fabric

A guided learning project: a daily education-domain CSV is ingested from the Fabric Lakehouse raw folder (`Files/raw`) into its landing folder (`Files/landing`), with validation, auditing and duplicate prevention.

**Tools:** Fabric Data Pipeline, Lakehouse, Warehouse (T-SQL), OneLake

## Features
- Configuration table drives folders and file names
- Audit record for each run
- Checks for configuration, source file, empty file and landing file
- File registry to prevent duplicate ingestion
- Controlled reprocessing with `p_force_reprocess`
- Date-partitioned landing folders

## Pipeline flow (`pl_raw_landing_ingestion`)
```mermaid
flowchart TD
  A[Set date and batch ID] --> B[Start audit]
  B --> C[Read and validate config]
  C --> D[Set file name and landing path]
  D --> E[Check source file exists and is not empty]
  E --> F{Already ingested and not forced?}
  F -- Yes --> G[Mark SKIPPED and stop]
  F -- No --> H[Copy raw to landing]
  H --> I[Check landing file exists]
  I --> J[Register file]
  J --> K[Mark SUCCESS]
```

## Screenshots
### Pipeline: setup and configuration
![Pipeline: setup and configuration](screenshots/pipeline_1.png)

### Pipeline: validations
![Pipeline: validations](screenshots/pipeline_2.png)

### Pipeline: copy and logging
![Pipeline: copy and logging](screenshots/pipeline_3.png)

### Audit table
![Audit table](screenshots/audit_table.png)

### File registry
![File registry](screenshots/file_registry.png)

### Configuration table
![Configuration table](screenshots/config_table.png)

### Raw folder
![Raw folder](screenshots/raw_folder.png)

### Landing folder
![Landing folder](screenshots/landing_folder.png)

## Parameters
| Name | Type | Example |
|---|---|---|
| p_config_id | Int | 1 |
| p_business_date | String | 2026-12-01 |
| p_parent_run_id | String | empty |
| p_force_reprocess | Boolean | false |

## Test scenarios (expected results)
| Scenario | Business date | Audit status |
|---|---|---|
| First run | 2026-12-01 | SUCCESS |
| Duplicate run | 2026-12-01 | SKIPPED |
| Next day | 2026-12-02 | SUCCESS |
| Missing file | 2026-12-06 | FILE_NOT_FOUND |

## Setup
1. Create a Lakehouse `lh_edu` and a Warehouse `wh_edu`.
2. Run `sql/setup.sql` in the Warehouse.
3. Upload the sample CSV to `Files/raw/` in the Lakehouse.
4. Build or sync the pipeline and run it.

## Planned next
Bronze, Silver and Gold transformations, Power BI report, and DEV/TEST/PROD deployment.

## Known issues
- The batch ID uses the wrong date format (`avd_1_20260001_v1`), so the same day of different months in a year gets the same ID. Fix: use `yyyyMMdd`.
- `source_file_size` is not saved on SUCCESS audit rows.
- The audit table stores the pipeline ID instead of its name.
- Source and landing file sizes are not compared.

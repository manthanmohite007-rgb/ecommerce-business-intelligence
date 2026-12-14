# E-commerce SQL Analysis

## Project workflow
1. Run `01_schema.sql` to create the database and tables.
2. Place the nine source CSV files in the `data/` folder.
3. Run `02_load_data.sql` from the repository root.
4. Run `03_data_validation.sql` to check row counts and key data relationships.
5. Run `04_business_analysis.sql` to answer the 12 business questions.

## Requirements
- MySQL 8.0+ (the analysis uses a CTE).
- Enable `LOCAL INFILE` in the MySQL client/connection to load CSV files.
- CSV filenames must match the names used in `02_load_data.sql`.

## Important notes
- `01_schema.sql` drops and recreates the project tables. Back up any existing data before running it.
- The load script expects `./data/<filename>.csv` paths and should be run from the repository root.
- The `NULLIF(TRIM(...), '')` conversions preserve missing values as SQL `NULL`.
- Payment-level refunds and item-level return refunds measure different things; do not add them together.

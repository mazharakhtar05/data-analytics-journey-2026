# 01 - Python for Data Analysis (Jan 2026)

This folder covers my foundational Python revision specifically geared toward handling, cleaning, and structuring raw data before moving into NumPy and Pandas.

## What I Covered Here
- **Data Structures & Comprehensions:** Working with nested dicts/lists, tuple unpacking, using sets to drop duplicates fast, and writing clean list/dict comprehensions.
- **Functions & Functional Helpers:** Writing reusable cleaning functions, `lambda` sorting keys, `zip()`, and `enumerate()`.
- **File Handling (CSV & JSON):** Reading and writing messy text/CSV files safely with `with open`, `csv.DictReader`, and parsing nested JSON payloads.
- **Exception Handling & Logging:** Catching bad data types (`ValueError`, `TypeError`) during parsing without crashing the whole script, plus basic pipeline logging.
- **Datetime & String Cleaning:** Standardizing inconsistent date formats (`strptime` / `strftime`), computing day differences, and stripping currency/whitespace noise using string methods and `re`.
- **Practice Mini-Script:** Putting everything together in a pure-Python raw log parser that cleans messy order records and generates a summary report.

## File Guide
1. `01_data_structures_and_comprehensions.py`
2. `02_functions_lambda_map_filter.py`
3. `03_file_handling_csv_json.py`
4. `04_exception_handling_and_logging.py`
5. `05_datetime_and_string_cleaning.py`
6. `06_practice_raw_log_parser.py`

# Topic: Standardizing Dates & Cleaning Messy Strings
# Jan 2026 - Practice Notes
# Why this matters: Inconsistent date strings ('2026/01/05' vs '05-Jan-2026') and
# noisy text fields (extra spaces, phone formats, SKUs) break joins and groupbys
# if not normalized early.

from datetime import datetime
import re

# ---------------------------------------------------------
# 1. Parsing Multiple Date Formats into ISO Standard (YYYY-MM-DD)
# ---------------------------------------------------------
messy_dates = ["2026-01-04", "08/01/2026", "15-Jan-2026", "2026/01/22", "invalid_date"]
supported_formats = ["%Y-%m-%d", "%d/%m/%Y", "%d-%b-%Y", "%Y/%m/%d"]


def normalize_date(date_str):
    for fmt in supported_formats:
        try:
            dt = datetime.strptime(date_str.strip(), fmt)
            return dt.strftime("%Y-%m-%d")
        except ValueError:
            continue
    return None

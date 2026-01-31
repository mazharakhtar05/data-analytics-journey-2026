# 02 - NumPy Fundamentals (Jan 2026)

This folder covers my transition from pure-Python loops into fast, vectorized numerical computing with NumPy. Since Pandas DataFrames sit directly on top of NumPy arrays, getting comfortable with shapes, axes, boolean masks, and `np.nan` handling makes data wrangling much clearer.

## Key Concepts Covered
- **Array Creation & Memory (`dtypes`):** Creating arrays (`arange`, `linspace`, `zeros`, `default_rng`), checking `.shape`, `.ndim`, `.dtype`, and seeing why fixed types save memory over Python lists.
- **Indexing, Slicing & Boolean Masks:** 1D/2D slicing, watching out for view vs. copy mutations, fancy indexing, and filtering rows with `&`, `|`, and `~`.
- **Vectorization & Broadcasting:** Replacing slow `for` loops with element-wise operations and understanding how NumPy stretches smaller arrays across matching dimensions.
- **Aggregations & Axis Logic:** Computing `sum`, `mean`, `median`, `std`, `percentile`, and `argmin`/`argmax` across `axis=0` (down columns) vs. `axis=1` (across rows).
- **Reshaping, Stacking & Conditional Labeling:** Using `.reshape()`, `.T`, `np.vstack`/`np.hstack`, and `np.where()` for fast `if-else` column logic.
- **Handling `np.nan` and `np.inf`:** Detecting broken numeric values and using NaN-safe functions (`np.nanmean`, `np.nanmedian`) for quick imputation.
- **Practice Mini-Notebook:** Simulating a 2D store-by-day sales matrix, cleaning missing POS values, flagging low-performing days, and calculating store KPIs.

## Notebook Index
1. `01_ndarray_creation_and_dtypes.ipynb`
2. `02_indexing_slicing_boolean_masking.ipynb`
3. `03_vectorization_and_broadcasting.ipynb`
4. `04_aggregations_and_axis_operations.ipynb`
5. `05_reshaping_stacking_and_splitting.ipynb`
6. `06_handling_nan_and_inf_values.ipynb`
7. `07_practice_sales_matrix_analysis.ipynb`

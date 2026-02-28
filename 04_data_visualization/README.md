# 04 - Data Visualization with Matplotlib & Seaborn (Feb 2026)

This folder covers exploratory and explanatory data visualization using Matplotlib's object-oriented API (`fig, ax`) and Seaborn's statistical plotting functions.

## Key Concepts Covered
- **Matplotlib Anatomy & Subplots:** Using `fig, ax = plt.subplots()`, customizing titles, axis labels, ticks, legends, gridlines, callout annotations (`ax.annotate()`), and saving clean figures.
- **Line, Bar & Trend Charts:** Plotting time-series trends with rolling averages, vertical/horizontal bars, grouped comparisons, and direct bar value labels (`ax.bar_label()`).
- **Distributions & Outliers:** Inspecting skewness and interquartile ranges with histograms + KDE (`sns.histplot`), boxplots (`sns.boxplot`), and violin plots (`sns.violinplot`).
- **Categorical & Relationship Plots:** Comparing subgroup rates (`sns.countplot`, `sns.barplot`) and multi-variable relationships (`sns.scatterplot` with `hue`/`size` and `sns.regplot`).
- **Heatmaps & Correlation Analysis:** Visualizing feature correlations (`df.corr()`) and 2D demand grids (e.g., day-of-week x hour) with annotated Seaborn heatmaps.
- **Practice Visual EDA Report:** Building a 4-panel executive summary figure analyzing revenue trends, category profit margins, plan-level churn rates, and support escalation patterns.

## Guide & Notebook Index
- `VISUALIZATION_CHEATSHEET.md`
1. `01_matplotlib_anatomy_and_subplots.ipynb`
2. `02_line_bar_and_trend_charts.ipynb`
3. `03_seaborn_distributions_and_outliers.ipynb`
4. `04_categorical_and_relationship_plots.ipynb`
5. `05_heatmaps_and_correlation_analysis.ipynb`
6. `06_practice_visual_eda_report.ipynb`

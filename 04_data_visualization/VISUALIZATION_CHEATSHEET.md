# Data Visualization Chart Selection Cheatsheet

Quick reference for picking the right chart based on the analytical question:

| Analytical Question | Best Chart Type | Primary Function | Key Tips |
| :--- | :--- | :--- | :--- |
| **How does a metric change over time?** | Line Chart (+ Rolling Avg) | `ax.plot()` / `sns.lineplot()` | Keep x-axis chronological; highlight peak/drop points with `ax.annotate()`. |
| **How do categories compare in magnitude?** | Horizontal / Vertical Bar | `ax.barh()` / `sns.barplot()` | Sort bars by value; use horizontal bars when category labels are long. |
| **What is the spread & skew of a numeric variable?** | Histogram + KDE | `sns.histplot(..., kde=True)` | Check mean vs. median; adjust `bins` so patterns aren't hidden or noisy. |
| **Where are the outliers across groups?** | Boxplot / Violin Plot | `sns.boxplot()` / `sns.violinplot()` | Great for comparing spend, delivery time, or tenure across customer tiers. |
| **How are two numeric variables related?** | Scatter + Trendline | `sns.scatterplot()` / `sns.regplot()` | Use `hue` for a 3rd categorical dimension and `alpha` to handle overplotting. |
| **Which variables correlate or when is peak demand?** | Annotated Heatmap | `sns.heatmap(..., annot=True)` | Use diverging colormaps (`coolwarm`) centered at 0 for correlations; sequential (`YlGnBu`) for counts. |

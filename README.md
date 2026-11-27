# Retail Sales & Profitability Intelligence

An end-to-end Data Analytics and Business Intelligence project focused on analyzing retail sales performance, understanding profitability drivers, identifying loss-making patterns, and predicting order profitability using Machine Learning.

## Project Overview

This project analyzes the Sample Superstore retail dataset to uncover meaningful business insights and support data-driven decision-making.

The analysis explores sales, profit, customer behavior, product performance, regional trends, and the impact of discount strategies. It also includes an interactive Power BI dashboard and a Machine Learning model for profitability prediction.

## Business Objectives

- Analyze overall sales and profitability performance.
- Identify profitable and loss-making products and customers.
- Evaluate the impact of discounts on profit margins.
- Compare performance across regions, categories, and customer segments.
- Build an interactive dashboard for business monitoring.
- Develop a classification model to predict order profitability.

## Dataset

The project uses the Sample Superstore dataset.

| Attribute   | Description               |
| ----------- | ------------------------- |
| Records     | 9,994 rows                |
| Features    | 21 columns                |
| Time Period | 2014–2017                 |
| Data Type   | Retail sales transactions |

The dataset includes information about orders, customers, products, regions, sales, discounts, and profits.

**Dataset files:**

- `data/Retail_Sales_Analysis.csv` — Main dataset used in Python and Machine Learning analysis.
- `Excel/Raw_Superstore_Dataset.xlsx` — Original raw dataset in Excel format.

## Tools & Technologies

- **Excel:** Data exploration and analysis.
- **SQL:** Data querying and business analysis.
- **Python:** Data cleaning, exploration, and analysis.
- **Pandas & NumPy:** Data manipulation.
- **Power BI:** Interactive dashboards and business intelligence.
- **Scikit-learn:** Machine Learning and model development.

## Project Workflow

1. **Data Understanding:** Explore the dataset, its structure, and business context.
2. **Data Analysis:** Investigate sales, profit, customers, products, and discounts.
3. **SQL Analysis:** Perform queries to answer business questions.
4. **Python Analysis:** Conduct data exploration and analytical operations.
5. **Business Intelligence:** Build interactive Power BI dashboards.
6. **Machine Learning:** Develop a Logistic Regression classification model to predict order profitability.

## Power BI Dashboard

The interactive dashboard contains four analytical sections:

- **Category Analysis:** Sales and profitability across product categories and subcategories.
- **Customer Analysis:** Customer and segment performance, including loss-making customers.
- **Discount Analysis:** Discount levels, profit margins, and their relationship with profitability.
- **Product Analysis:** Product-level sales, profit, and profitability status.

The Power BI report is available in:

`PowerBI/Retail_Sales_Analysis.pbix`

## Machine Learning

A Logistic Regression classification model was developed to predict order profitability.

**Model artifact:**

`Machine_Learning/models/profitability_logistic_regression.joblib`

**Notebook:**

`Machine_Learning/notebooks/01_Profitability_Prediction.ipynb`

## Repository Structure

```text
Retail-Sales-Profitability-Intelligence/
│
├── data/
│   └── Retail_Sales_Analysis.csv
│
├── Excel/
│   └── Raw_Superstore_Dataset.xlsx
│
├── Python/
│   └── Retail_Sales_Analysis.ipynb
│
├── SQL/
│   └── 01_SQL_Analysis.sql
│
├── PowerBI/
│   └── Retail_Sales_Analysis.pbix
│
├── Machine_Learning/
│   ├── notebooks/
│   │   └── 01_Profitability_Prediction.ipynb
│   └── models/
│       └── profitability_logistic_regression.joblib
│
└── Documentation/
    ├── Project_Documentation.docx
    ├── Project_Guide.docx
    ├── Project_Presentation.pdf
    └── Retail_Sales_Project_Overview_and_Progress.docx
```

## Documentation

Additional project documentation, guides, progress records, and presentation materials are available in the `Documentation/` directory.

## Project Status

The project includes data analysis, SQL queries, Python notebooks, Power BI dashboards, and a Machine Learning model.

Further improvements and analytical insights may be added over time.

---

**Developed as a Data Analytics & Business Intelligence Portfolio Project.**

# 📊 Retail Sales & Profitability Intelligence

<p align="center">
  <img src="https://img.shields.io/badge/Project-Data_Analytics-blue?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Business-Intelligence-F2C811?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Machine-Learning-orange?style=for-the-badge" />
</p>

<p align="center">
  <b>Turning Retail Data into Business Insights & Smarter Decisions.</b>
</p>

<p align="center">
  An end-to-end Data Analytics and Business Intelligence project focused on analyzing retail sales, uncovering profitability drivers, identifying business weaknesses, and predicting order profitability using Machine Learning.
</p>

<p align="center">
  <a href="https://github.com/MoSaber265/Retail-Sales-Profitability-Intelligence">
    <img src="https://img.shields.io/badge/GitHub-Repository-181717?style=flat&logo=github" />
  </a>
  <img src="https://img.shields.io/badge/Python-3776AB?style=flat&logo=python&logoColor=white" />
  <img src="https://img.shields.io/badge/SQL-4479A1?style=flat&logo=mysql&logoColor=white" />
  <img src="https://img.shields.io/badge/Power_BI-F2C811?style=flat&logo=powerbi&logoColor=black" />
  <img src="https://img.shields.io/badge/Scikit--Learn-F7931E?style=flat&logo=scikitlearn&logoColor=white" />
</p>

---

## 📌 Table of Contents

- [Project Overview](#-project-overview)
- [Business Objectives](#-business-objectives)
- [Dataset](#-dataset)
- [Tools & Technologies](#️-tools--technologies)
- [Project Workflow](#-project-workflow)
- [Analysis Areas](#-analysis-areas)
- [Power BI Dashboard](#-power-bi-dashboard)
- [Machine Learning](#-machine-learning)
- [Repository Structure](#-repository-structure)
- [Documentation](#-documentation)
- [Getting Started](#-getting-started)
- [Author](#-author)

---

## 🎯 Project Overview

Retail businesses generate large amounts of transactional data every day. However, raw sales data alone does not explain why some products, customers, or regions generate profits while others lead to losses.

This project uses the **Sample Superstore Dataset** to explore retail performance from multiple analytical perspectives.

The goal is to transform raw transactional data into meaningful business insights through:

- Data exploration and analysis.
- SQL-based business queries.
- Python-based data analysis.
- Interactive Power BI dashboards.
- Machine Learning for profitability prediction.

The project combines analytical techniques with business thinking to support better data-driven decisions.

---

## 💼 Business Objectives

The project aims to answer important business questions:

1. How is the business performing in terms of sales and profitability?
2. Which product categories and subcategories generate the highest profits?
3. Which customers contribute to business losses?
4. How do discount strategies affect profitability?
5. Which regions and customer segments perform best?
6. Can Machine Learning help predict whether an order will be profitable?

---

## 📂 Dataset

The project uses the **Sample Superstore Dataset**.

| Attribute | Description |
|---|---|
| Records | 9,994 rows |
| Features | 21 columns |
| Time Period | 2014–2017 |
| Data Type | Retail Sales Transactions |

The dataset contains information about:

- Orders and order dates.
- Customers and customer segments.
- Products and categories.
- Geographic regions.
- Sales, discounts, and profits.

### Dataset Files

| File | Description |
|---|---|
| `data/Retail_Sales_Analysis.csv` | Main dataset used in Python and Machine Learning |
| `Excel/Raw_Superstore_Dataset.xlsx` | Original raw dataset |

---

## 🛠️ Tools & Technologies

| Technology | Purpose |
|---|---|
| Python | Data exploration, cleaning, and analysis |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical operations |
| SQL | Business queries and data analysis |
| Excel | Data exploration and spreadsheet analysis |
| Power BI | Interactive dashboards and visualization |
| Scikit-learn | Machine Learning model development |
| Matplotlib | Data visualization |
| Git & GitHub | Version control and project management |

---

## 🔄 Project Workflow

The project follows an analytical workflow:

**1. Data Understanding**
- Explore dataset structure and features.
- Understand the business context.
- Identify relevant analytical questions.

**2. Data Analysis**
- Investigate sales and profitability.
- Analyze customer and product performance.
- Explore regional and discount patterns.

**3. SQL Analysis**
- Use SQL queries to answer business questions.
- Analyze sales, profits, customers, and products.

**4. Python Analysis**
- Perform exploratory data analysis.
- Use Pandas and NumPy for data operations.
- Explore patterns and relationships in the dataset.

**5. Business Intelligence**
- Develop interactive Power BI dashboards.
- Create analytical views for different business areas.
- Support business performance monitoring.

**6. Machine Learning**
- Prepare data for classification.
- Develop a Logistic Regression model.
- Predict order profitability.

---

## 📈 Analysis Areas

The project explores six important areas of retail performance.

<details>
<summary><b>1. Executive Overview</b></summary>

A high-level overview of the overall business performance.

**Focus areas:**
- Total sales and profit.
- Orders and customer metrics.
- Overall business performance.
- Sales and profit trends.

</details>

<details>
<summary><b>2. Category Analysis</b></summary>

Analyzing sales and profitability across product categories and subcategories.

**Focus areas:**
- Category-level sales and profit.
- Subcategory profitability.
- Regional performance.
- Loss-making subcategories.

</details>

<details>
<summary><b>3. Regional Analysis</b></summary>

Understanding geographical differences in business performance.

**Focus areas:**
- Regional sales and profit.
- Profit margins across regions.
- Comparing regional performance.
- Identifying regional profitability patterns.

</details>

<details>
<summary><b>4. Customer Analysis</b></summary>

Understanding customer contribution to business performance.

**Focus areas:**
- Customer sales and profit.
- Segment performance.
- Customer profitability.
- Identifying loss-making customers.

</details>

<details>
<summary><b>5. Discount Analysis</b></summary>

Investigating the relationship between discount strategies and profitability.

**Focus areas:**
- Discount levels and total sales.
- Discount impact on profit.
- Profit margins across discount levels.
- Identifying potentially unprofitable discount strategies.

</details>

<details>
<summary><b>6. Product Analysis</b></summary>

Evaluating product-level performance and identifying profitable and loss-making products.

**Focus areas:**
- Product sales and profit.
- Product profit margins.
- Profitable products.
- Loss-making products.

</details>

---

## 📊 Power BI Dashboard

The interactive Power BI report consists of **six analytical pages**, each providing a different perspective on retail business performance.

### 🏠 1. Executive Overview

A high-level view of overall business performance, including sales, profit, orders, customers, and key business trends.

<p align="center">
  <img src="assets/dashboard/executive-overview.PNG" width="100%" alt="Executive Overview Dashboard" />
</p>

---

### 📦 2. Category Analysis

Analyzing sales and profitability across product categories and subcategories, highlighting profitable and loss-making areas.

<p align="center">
  <img src="assets/dashboard/category-analysis.PNG" width="100%" alt="Category Analysis Dashboard" />
</p>

---

### 🌍 3. Regional Analysis

Comparing sales, profit, and profitability performance across different geographical regions.

<p align="center">
  <img src="assets/dashboard/regional-analysis.PNG" width="100%" alt="Regional Analysis Dashboard" />
</p>

---

### 👥 4. Customer Analysis

Understanding customer contribution, segment performance, and identifying loss-making customers.

<p align="center">
  <img src="assets/dashboard/customer-analysis.PNG" width="100%" alt="Customer Analysis Dashboard" />
</p>

---

### 🏷️ 5. Discount Analysis

Exploring how discount levels affect sales, profit, and profit margins.

<p align="center">
  <img src="assets/dashboard/discount-analysis.PNG" width="100%" alt="Discount Analysis Dashboard" />
</p>

---

### 🛍️ 6. Product Analysis

Evaluating product-level sales, profit margins, and identifying profitable and loss-making products.

<p align="center">
  <img src="assets/dashboard/product-analysis.PNG" width="100%" alt="Product Analysis Dashboard" />
</p>

---

**Power BI Report:** [Retail_Sales_Analysis.pbix](PowerBI/Retail_Sales_Analysis.pbix)

---

## 🤖 Machine Learning

The project also includes a Machine Learning component focused on predicting order profitability.

**Model:** Logistic Regression Classification

**Objective:** Predict whether an order is profitable or loss-making.

### Project Files

- **Notebook:** [01_Profitability_Prediction.ipynb](Machine_Learning/notebooks/01_Profitability_Prediction.ipynb)
- **Trained Model:** [profitability_logistic_regression.joblib](Machine_Learning/models/profitability_logistic_regression.joblib)

The notebook contains the model development workflow, while the trained model is saved for future use.

---

## 📁 Repository Structure

```text
Retail-Sales-Profitability-Intelligence/
│
├── assets/
│   └── dashboard/
│       ├── executive-overview.PNG
│       ├── category-analysis.PNG
│       ├── regional-analysis.PNG
│       ├── customer-analysis.PNG
│       ├── discount-analysis.PNG
│       └── product-analysis.PNG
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
│   │
│   └── models/
│       └── profitability_logistic_regression.joblib
│
├── Documentation/
│   ├── Project_Documentation.docx
│   ├── Project_Guide.docx
│   ├── Project_Presentation.pdf
│   └── Retail_Sales_Project_Overview_and_Progress.docx
│
├── .gitignore
└── README.md
```

---

## 📚 Documentation

Additional project materials are available in the `Documentation/` directory.

| Document | Description |
|---|---|
| [Project Documentation](Documentation/Project_Documentation.docx) | Detailed project documentation |
| [Project Guide](Documentation/Project_Guide.docx) | Project guide and workflow |
| [Project Presentation](Documentation/Project_Presentation.pdf) | Project presentation |
| [Project Overview & Progress](Documentation/Retail_Sales_Project_Overview_and_Progress.docx) | Project overview and progress record |

---

## 🚀 Getting Started

To explore the project locally:

**1. Clone the repository**

```bash
git clone https://github.com/MoSaber265/Retail-Sales-Profitability-Intelligence.git
```

**2. Navigate to the project directory**

```bash
cd Retail-Sales-Profitability-Intelligence
```

**3. Explore the project files**

- Open the Python notebook using Jupyter Notebook.
- Review the SQL analysis file.
- Open the Power BI report using Power BI Desktop.
- Explore the Machine Learning notebook and saved model.

---

## 👨‍💻 Author

**Mohamed Saber**

IT & Computer Science Student | Aspiring Data Analyst

- GitHub: [MoSaber265](https://github.com/MoSaber265)
- LinkedIn: [Mohamed Saber](https://www.linkedin.com/in/mo-eng)

---

<p align="center">
  <b>Built with curiosity, analytical thinking, and a passion for turning data into insights.</b>
</p>

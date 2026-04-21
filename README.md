# 📊 Customer Churn Analysis & RFM Segmentation Dashboard

---

## 🧠 Business Problem

In today’s competitive e-commerce landscape, companies face a critical challenge:

> **Customers are leaving — but businesses don’t know who, why, or when.**

Without proper analytics:
- High-value customers churn unnoticed  
- Marketing efforts are not targeted  
- Revenue opportunities are lost  
- Decision-making is reactive instead of proactive  

Most transactional datasets do not explicitly define **customer churn**, making it even harder to derive actionable insights.

---

## 🎯 Project Objective

This project was developed to:

- Identify customers at risk of churn  
- Segment customers based on value and behavior  
- Transform raw transactional data into business-ready insights  
- Enable data-driven decision-making through a structured dashboard  

---

## 🛠️ Tools & Technologies

- **SQL Server (T-SQL)** → Data cleaning, transformation, feature engineering  
- **Power BI** → Dashboard development & data storytelling  
- **GitHub** → Documentation & version control  

---

## 🧹 Data Engineering & SQL Workflow (CORE STRENGTH)

This project goes beyond analysis — it demonstrates **real-world data preparation**, which is often the most critical part of any data project.

### 🔹 1. Raw Data Challenges

The dataset contained:
- Missing values  
- Incorrect data types (numeric stored as text)  
- Null customer IDs  
- Negative and invalid quantities  
- No churn definition  

---

### 🔹 2. Two-Layer Data Architecture

To ensure reliability, a **multi-stage SQL pipeline** was implemented:

#### 🧱 Raw Layer (`OnlineRetail_Raw`)
- All columns stored as `VARCHAR`
- Ensured **zero data loss during ingestion**
- Used for initial staging and inspection

#### 🧼 Clean Layer (`OnlineRetail_Clean`)
- Applied:
  - `TRY_CAST()` for safe type conversion  
  - Removal of null and invalid records  
  - Filtering of negative quantities  
- Converted columns to proper data types:
  - INT, FLOAT, DATETIME  

---

### 🔹 3. Feature Engineering

Created a refined customer-level dataset:

- `TotalOrders` → Customer purchase frequency  
- `TotalSpent` → Customer monetary value  
- `LastPurchaseDate` → Behavioral tracking  

---

### 🔹 4. Churn Definition (Custom Logic)

Since no churn column existed:

> Customers with **Recency > 90 days** were classified as churned

This mimics real-world business logic where inactivity signals disengagement.

---

### 🔹 5. Final Analytical Table

A clean and structured table (`Customer_Summary`) was created:

✔ Fully cleaned  
✔ Feature-rich  
✔ Analysis-ready  

This table served as the **single source of truth** for Power BI.

---

### 🔹 6. RFM Segmentation

Customers were scored based on:

- **Recency (R)** → How recently they purchased  
- **Frequency (F)** → How often they purchase  
- **Monetary (M)** → How much they spend  

Segments created:

- 🟢 Champions  
- 🔵 Loyal Customers  
- 🟡 New Customers  
- 🟠 At Risk  
- ⚪ Others  

---

## 📊 Dashboard Overview

The dashboard provides a **clear and interactive business view** of customer behavior.

### 🔑 Key Metrics:
- Total Customers  
- Total Revenue  
- Churn Rate  

### 📈 Visual Insights:
- Customer distribution by RFM segment  
- Revenue contribution by segment  
- Churn vs Active customers  
- Top customers driving revenue  

---

## 📸 Dashboard Preview

![Dashboard](https://github.com/HamzyinTech/Customer-Churn-RFM-Analysis/blob/main/Customer%20Churn%20Analyticcs/Image/Customer_Churn%20Analytics_Dash.png)

---

## 💡 Key Insights

- A small percentage of **Champions generate the majority of revenue**  
- **At Risk customers show declining engagement and need retention strategies**  
- Churn is strongly linked to inactivity (recency)  
- Customer segmentation enables **targeted marketing and personalization**  

---

## 📈 Business Impact

This project demonstrates how data can be leveraged to:

- Reduce customer churn  
- Improve retention strategies  
- Increase revenue through segmentation  
- Support data-driven decision-making  

---

## 🚀 Future Improvements

- Build a **machine learning churn prediction model (Python)**  
- Deploy dashboard using Power BI Service (enterprise environment)  
- Add time-series forecasting for sales trends  
- Enhance dashboard interactivity with drill-through analysis  

---

## 📂 Project Structure




Customer-Churn-RFM-Analysis/
│
├── 📁 reports/
│ └── churn_dashboard.pdf
│
├── 📁 images/
│ └── dashboard_preview.png
│
├── 📁 sql/
│ └── churn_analysis.sql
│
└── README.md




---

## 👤 Author

**Hamad Oyegoke**  
Data Analyst | SQL | Power BI | Python  

---

## ⭐ Final Note

This project showcases:

✔ End-to-end data analysis workflow  
✔ Strong SQL data engineering skills  
✔ Business-focused problem solving  
✔ Effective data storytelling  

> From raw messy data → to clean structured insights → to business decision support

---

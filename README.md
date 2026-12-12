# Instacart Market Basket & Customer Retention Analysis

🔗 **[View Interactive Tableau Public Dashboard](https://public.tableau.com/views/Instacart_analysis/OverallOverview?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)**

## Project Overview
An end-to-end retail analytics project analyzing **3.42M+ grocery orders** across **206,209 customers**, **49,688 products**, **134 aisles**, and **21 departments** using **SQL** and **Tableau Public**. The goal is to uncover customer purchasing frequency, peak ordering windows, and product/aisle reorder loyalty.

## Key Business Insights
- **Customer Segmentation:** Customers split into **Active Users (36%)**, **Moderate Users (28%)**, and **Low Activity Users (36%)**, averaging **15 orders per customer** and **10 items per basket**.
- **Top Departments (Volume vs. Loyalty):** **Produce** leads total volume (9.48M purchases, 64.99% reorder rate), while **Dairy Eggs** achieves the highest reorder loyalty (**67.0%** across 5.41M purchases), followed by **Beverages** (65.35%).
- **Top Products:** **Banana** (472,565 orders; 398,609 reorders) and **Bag of Organic Bananas** (379,450 orders; 315,913 reorders) dominate repeat demand.
- **Peak Ordering Window:** Order volume peaks sharply at **10:00 AM** (271,885 orders) across the week.
- **Aisle Retention:** **Fresh Fruits** (3.64M purchases; 71.81% reorder rate) and **Fresh Vegetables** (3.42M) lead overall volume, while **Milk** achieves the highest aisle reorder rate (**78.14%**).

## Dashboard Architecture (3 Interactive Views)
1. **Overall Overview:** Customer tier 100% ribbon filter, Most Ordered vs. Reordered Products, and Dual-Axis Top Departments (Sales + Reorder Rate %) with dynamic Top N parameter.
2. **Detailed Orders Overview:** Overall KPIs (`3.42M+` orders, `15` avg orders/user, `10` avg basket size), Hourly Order Distribution (`0–23h`), and Top 5 Department Sales with dynamic Weekday parameter (`All` / `Sun–Sat`).
3. **Aisle Analysis:** Top 10 Aisles pill-bar ranking wired to a dynamic metric switcher (`Total Purchases`, `Reordered Purchases`, `Reorder Rate %`) with click-to-filter drill-down into Top 10 Products per aisle.

## Tools & Skills Used
- **SQL & Excel:** Data exploration, aggregation, reorder rate modeling, and validation (`Instacart_analysis_separated.xlsx`).
- **Tableau Public:** Snowflake schema modeling, Parameters, Sets, Context Filters, Dual-Axis & Pill-Bar charts, Filter Actions, and multi-page Navigation.

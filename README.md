# **Sales Performance Dashboard** 📊💼

### *Where a retail business makes and loses money*

![Dashboard Snapshot](dashboard.png)  

---

## **Project Overview** 🌍

This project cleans, models, queries and visualizes **9,993 retail order lines** (US orders, 2014 to 2017; 9,994 in the raw data, minus one repeated line) to find which customer segments, regions, products and discount levels drive profit. It uses **Python**, **MySQL** and **Tableau**.

The result is an interactive Tableau dashboard with KPIs for sales, profit, units and discounted sales, plus SQL scripts and an EDA notebook that back it up.

**Headline numbers:** $2,296,919.49 in sales, $286,409.08 in profit (12.5% margin), 37,871 units.

---

## **Key Skills Developed** 💡

* **Data Cleaning & Preprocessing** using *Pandas & NumPy* 🧹
* **Exploratory Data Analysis (EDA)** using *SQL, Matplotlib, & Seaborn* 🔍
* **SQL Query Development** for analytical insights 🗂️
* **Tableau Dashboard Design** for business intelligence visualization 📊
* **Data Integration** between *Python, SQL, and Tableau* 🔗
* **Analytical Thinking & Insight Communication** 🧠

---

## **Dataset Details** 📑

**Source:** [Tableau Public Sample Dataset](https://public.tableau.com/app/learn/sample-data) (Superstore)  
**Records:** 9,994 raw, 9,993 after cleaning  
**Coverage:** United States only, 49 states, orders from 2014 to 2017  
**Features:** 21 columns (29 after data cleaning and processing)  
**Data Type:** Sales transactions with geographic, product, customer, and order information

### **Key Attributes:**

* **Customer Data:** `customer_id`, `customer_name`, `segment`
* **Geographic Data:** `country`, `state`, `city`, `region`
* **Order Details:** `order_date`, `ship_date`, `ship_mode`
* **Product Data:** `product_id`, `category`, `sub_category`, `product_name`
* **Financial Metrics:** `sales`, `discount`, `profit`, `profit_margin`, `discounted_sales`

`data_dictionary.csv` describes every field.

---

## **Questions** 🎯

This project looks for answers to four questions:

* Which **customer segments and regions** are the most profitable?
* How do **discounts** affect overall profitability?
* What are the **top-performing products and categories**?
* How do **shipping methods and lead times** impact sales?

---

## **Approach** 🧭

1. **Data Cleaning & Preparation** (`preprocessing_dataset.ipynb`)

   * Checked for null values (none), inconsistent categories and ID formats, and impossible values. Converted dates, split them into year, month and day, and derived `profit_margin` and `discounted_sales`.
   * Removed one repeated order line (order US-2014-150119, identical to another line except for `row_id`), leaving 9,993 rows. This changed total sales by -$281.37 and profit by +$12.06.
2. **SQL Data Loading** (`dataset_to_sql.ipynb`)

   * Split the cleaned data into four MySQL tables (`customer`, `product`, `orders`, `sales`) with primary and foreign keys.
3. **SQL Analysis** (`*_analysis.sql`)

   * Wrote queries on customers, products, sales and orders using joins, grouped aggregates and `DATEDIFF`.
4. **Exploratory Data Analysis** (`eda.ipynb`)

   * Ran those queries from Python and charted the results with Matplotlib and Seaborn.
5. **Visualization in Tableau** (`Sales Performance Dashboard.twb`)

   * Built an interactive dashboard on `cleaned_superstore.csv` with a metric selector (sales, profit, units, discounted sales), filters for quarter, segment, region and category, and views by month, state, sub-category and customer.

---

## **Analysis Steps** 🔍

### **1. Customer Analysis** 👥 (`customer_analysis.sql`)

* **Demographic Distribution:** Count customers by region, state and city.
* **Segment Performance:** Measure sales, profit, and order quantity by segment.
* **Geographic Insights:** Compare sales and profit across locations.
* **Purchase Patterns:** Track orders per customer, average order value, and each customer's most-bought product.

### **2. Product Analysis** 📦 (`product_analysis.sql`)

* **Top Products:** Rank by revenue and quantity sold.
* **Category Performance:** Evaluate sales and units sold by category and sub-category.
* **Product Trends:** Look for seasonal patterns in demand by category.

### **3. Sales Analysis** 💰 (`sales_analysis.sql`)

* **Overall Performance:** Analyze revenue, profit, and quantity over time.
* **Profitability:** Compare margins across categories and sub-categories.
* **Discount Impact:** Measure how discount levels relate to sales and profit.

### **4. Orders & Shipping Analysis** 🚚 (`orders_analysis.sql`)

* **Order Volume:** Track order counts by month and year.
* **Shipping Mode Performance:** Compare modes by sales, profit, and delivery time.
* **Lead Time Analysis:** Compare order-to-ship duration with average sales.

---

## **Key Findings** 🏆

All figures are computed from `cleaned_superstore.csv`.

**Profit drops sharply once discounts pass 20%.**

| Discount band | Sales | Profit | Margin | Order lines at a loss |
| --- | --- | --- | --- | --- |
| 0% | $1,087,908 | $320,988 | 29.5% | 0 of 4,798 |
| Up to 20% | $846,522 | $100,785 | 11.9% | 523 of 3,803 |
| 20% to 40% | $233,857 | -$35,805 | -15.3% | 414 of 459 |
| Over 40% | $128,632 | -$99,559 | -77.4% | 933 of 933 |

* **Furniture earns little:** $741,718 in sales, $18,463 in profit (2.5% margin), against about 17% for Technology and Office Supplies.
* **Three sub-categories lose money:** Tables (-$17,725), Bookcases (-$3,473) and Supplies (-$1,189).
* **Central is the weakest region** at a 7.9% margin. West is highest at 14.9%.
* **Consumer has the most sales ($1.16M) but the lowest margin** (11.5%). Home Office has the highest (14.0%).
* **Shipping mode has little effect on margin** (12.1% to 13.9%).

These are descriptive results. I have not tested what causes them.

---

## **Deliverables** 📦

* ✅ **Cleaned dataset:** `cleaned_superstore.csv`
* 📘 **Notebooks:** cleaning, SQL loading and EDA
* 💾 **SQL scripts:** customer, product, sales and orders analysis
* 📊 **Tableau dashboard:** `Sales Performance Dashboard.twb`

---

## **Limitations** ⚠️

* **Correlation only.** Heavy discounts go with losses, but I haven't tested whether they cause them.
* **The repeated order line may be a real repeat purchase.** It matched another line in every field except `row_id`, so I treated it as a duplicate. The effect is 0.01% of sales either way.
* **Sample data.** The figures describe the Superstore sample dataset, not a real business.

---

## **Installation** ⚙️

### **Prerequisites:**

* Python 3.8+
* MySQL 8+ (the preferred-product query uses a window function)
* Jupyter Notebook or VS Code
* Tableau (for the dashboard)

### **Setup Steps:**

```bash
# Clone the repository
git clone https://github.com/markcelemen/sales-performance-dashboard.git
cd sales-performance-dashboard

# Install dependencies
pip install -r requirements.txt

# Run Jupyter Notebook
jupyter notebook
```

---

## **Usage** 🚀

1. Run `preprocessing_dataset.ipynb` to clean the data and write `cleaned_superstore.csv`.
2. In MySQL, run `superstore_sales.sql` to create the database.
3. Run `dataset_to_sql.ipynb` to load the tables. It connects to MySQL on `localhost` as `root` and asks for your password when you run it; change the host or user in the connection cell if yours differ. Skip the cells marked "optional: drop table". They are for rebuilding existing tables, and running them in order drops the table the previous cell just created.
4. Run the `*_analysis.sql` scripts, or `eda.ipynb`, to reproduce the results.
5. Open `Sales Performance Dashboard.twb` in Tableau. It reads `cleaned_superstore.csv` directly, so no database connection is needed.

---

## **Future Enhancements** 🔮

* **Predictive Analytics:** Forecast future sales using time-series models.
* **Customer Segmentation:** Apply clustering algorithms (e.g., K-Means).
* **KPI Automation:** Auto-refresh Tableau dashboards via scheduled data extracts.

---

## **How to Contribute** 🤝

Contributions are welcome!

1. Fork the repository 🍴
2. Create a feature branch (`git checkout -b feature-branch`) 🌱
3. Commit your changes (`git commit -m 'Add feature'`) 📝
4. Push the branch (`git push origin feature-branch`) 🚀
5. Open a Pull Request 🔀

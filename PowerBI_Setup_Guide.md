# Amazon Financial Dashboard — Power BI Setup Guide

## Step 1: Load the Dataset
1. Open Power BI Desktop
2. **Get Data → Text/CSV** → select `amazon_financial_dataset.csv` (in the repo root)
3. In Power Query: set `Order_Date` to **Date** type, all money columns to **Decimal Number**
4. Click **Close & Apply**

---

## Step 2: Create a Calendar Table (for time intelligence)
In **Modeling → New Table**, paste:
```
Calendar = CALENDAR(MIN(Amazon[Order_Date]), MAX(Amazon[Order_Date]))
```
Add columns:
```
Year   = YEAR('Calendar'[Date])
Month  = MONTH('Calendar'[Date])
MonthName = FORMAT('Calendar'[Date], "MMM YYYY")
Quarter = "Q" & QUARTER('Calendar'[Date])
```
Mark it as a **Date Table** (right-click → Mark as Date Table → Date).

**Create relationship:** `Calendar[Date]` → `Amazon[Order_Date]` (Many-to-One)

---

## Step 3: DAX Measures
Create a **Measures** table. Add these measures:

### Core KPIs
```dax
Total Revenue = SUM(Amazon[Revenue])

Total Profit = SUM(Amazon[Profit])

Total Expenses =
    SUM(Amazon[Shipping_Cost]) +
    SUM(Amazon[Marketing_Cost]) +
    SUM(Amazon[Operating_Expense])

Profit Margin % = DIVIDE([Total Profit], [Total Revenue], 0)

Total Orders = DISTINCTCOUNT(Amazon[Order_ID])

Average Order Value = DIVIDE([Total Revenue], [Total Orders], 0)
```

### Time Intelligence
```dax
YTD Revenue =
CALCULATE([Total Revenue], DATESYTD('Calendar'[Date]))

YTD Profit =
CALCULATE([Total Profit], DATESYTD('Calendar'[Date]))

MoM Revenue Growth =
VAR CurrentRev = [Total Revenue]
VAR PrevRev = CALCULATE([Total Revenue], DATEADD('Calendar'[Date], -1, MONTH))
RETURN DIVIDE(CurrentRev - PrevRev, PrevRev, 0)

YoY Revenue Growth =
VAR CurrentRev = [Total Revenue]
VAR PrevRev = CALCULATE([Total Revenue], SAMEPERIODLASTYEAR('Calendar'[Date]))
RETURN DIVIDE(CurrentRev - PrevRev, PrevRev, 0)
```

### Customer Measures
```dax
Prime Revenue =
CALCULATE([Total Revenue], Amazon[Customer_Type] = "Prime")

Prime Profit =
CALCULATE([Total Profit], Amazon[Customer_Type] = "Prime")

Prime Revenue % =
DIVIDE([Prime Revenue], [Total Revenue], 0)
```

---

## Step 4: Build the 5 Report Pages

### Page 1 — Executive Overview
| Visual | Fields |
|--------|--------|
| Card (×6) | Total Revenue, Total Profit, Profit Margin %, Total Orders, Avg Order Value, Total Expenses |
| Line Chart | X: Calendar[MonthName] · Y: Total Revenue, Total Profit |
| Map | Location: Country · Size: Total Revenue |
| Clustered Bar | Axis: Product_Category · Values: Total Revenue, Total Profit |

**Add Slicers:** Year, Region, Customer_Type

---

### Page 2 — Profitability Analysis
| Visual | Fields |
|--------|--------|
| Bar Chart (Top 10) | Filter Top N by Profit · Axis: Product_Name · Value: Total Profit |
| Bar Chart (Bottom 10) | Filter Bottom N · Axis: Product_Name · Value: Total Profit |
| Waterfall | Category: Revenue/Cost/Shipping/Marketing/OpEx/Profit · Values: amounts |
| Matrix | Rows: Product_Category · Values: Revenue, Profit, Margin % |

---

### Page 3 — Regional Analysis
| Visual | Fields |
|--------|--------|
| Filled Map | Location: Region/Country · Color: Total Revenue |
| Stacked Bar | Axis: Region · Values: Revenue, Profit |
| Donut Chart | Legend: Region · Values: Total Revenue |
| KPI Cards | Profit Margin % by Region |
| Matrix | Rows: Region · Columns: Year · Values: Revenue |

---

### Page 4 — Expense Analysis
| Visual | Fields |
|--------|--------|
| Stacked Bar | Axis: Product_Category · Values: Shipping, Marketing, Operating |
| Pie/Donut | Legend: Expense Type · Values: Total amounts |
| Line Chart | X: MonthName · Y: Shipping, Marketing, Operating costs |
| Scatter | X: Total Expenses · Y: Total Profit · Details: Product_Category |

---

### Page 5 — Customer Analysis
| Visual | Fields |
|--------|--------|
| Card (×4) | Prime Revenue, Prime Profit, Prime Revenue %, Avg Order Value |
| Grouped Bar | Axis: Customer_Type · Values: Revenue, Profit |
| Donut | Legend: Customer_Type · Values: Total Revenue |
| Matrix | Rows: Product_Category · Columns: Customer_Type · Values: Revenue |
| Line Chart | X: MonthName · Y: Prime Revenue vs Non-Prime Revenue |

---

## Step 5: Formatting & Theming
- **Theme colors:** Dark Navy (#1F2D3D) + Amazon Orange (#FF9900)
- Set **Canvas background** to white for all pages
- Use **Segoe UI** font throughout
- Enable **Cross-filtering** between visuals
- Add **Page navigation** buttons at the top of each page
- Add a **Report header** banner with company name and date slicer

---

## Step 6: Publish
1. **File → Publish → Power BI Service**
2. Set **Scheduled Refresh** if connecting to live data
3. Share dashboard with stakeholders via **Power BI workspace**

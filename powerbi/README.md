# HR Analytics Dashboard (Power BI)

An HR dashboard built in **Power BI Desktop** for a dataset of 3,000 employees: engagement, satisfaction, work-life balance and performance by department and employment status.

![HR Analytics Dashboard](dashboard.png)

**Files**
- [HR-analysis.pbix](HR-analysis.pbix): the Power BI Desktop report (open it in Power BI Desktop to use the filters and drill-throughs)
- [HR-analysis-dashboard.pdf](HR-analysis-dashboard.pdf): the main page exported to PDF
- [dashboard.png](dashboard.png): the same page as an image

The report is not published to Power BI Service, which requires a work or school account; the files above are the way to view it.

## What the dashboard shows
- **KPI cards:** number of employees (3,000), average engagement (59%), average satisfaction (60%)
- **Engagement by department** and **satisfaction by department**, each with an average reference line
- **Work-life balance dynamics** by month, September 2022 to July 2023, with a range slider
- **Performance score** split as a donut chart
- **Filter by status:** Active, Future Start, Leave of Absence, Terminated for Cause, Voluntarily Terminated

The report file also has seven supporting pages (engagement, satisfaction, work-life balance, dismissal and their averages).

## What the numbers say (all statuses selected)

| Metric | Result |
|---|---|
| Engagement by department | Executive Office is highest at 68%; the other five departments are within 58–61% |
| Satisfaction by department | Sales, Software Engineering and Executive Office lead at 62–63%; Admin Offices is lowest at 50% |
| Work-life balance by month | Stays within 57–63%, no clear trend |
| Performance score | 78.7% Fully Meets, 12.3% Exceeds, 5.9% Needs Improvement, 3.1% PIP |

Admin Offices stands out: its satisfaction is 10 points below the company average of 60%, while its engagement (59%) matches the average.

## Limitations
- The dashboard describes the data; it does not explain why Admin Offices is less satisfied or why Executive Office is more engaged.
- Department averages are shown without group sizes, so small departments may be less reliable than the chart suggests.

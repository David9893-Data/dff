# HR Attrition Analytics

> What if a company could see exactly where it's losing people — and how much it costs?

End-to-end **analytics project** on the IBM HR Attrition dataset (1,470 employees, 35 attributes).
Three structured notebooks take the data from a quality audit to **three quantified retention recommendations** worth an estimated **€4-5M in annual savings**.

Built with **Python + DuckDB + SQL** — the typical Data Analyst / Analytics Engineer workflow.

---

## 🎯 The business question

> The company loses **16% of its workforce every year**.
> If only three actions can be funded next year, **which ones, and what's the expected ROI?**

That's the question this project answers.

---

## 📊 Headline findings

| Driver | Observation | Impact |
|---|---|---|
| **Overtime** | 30.5% attrition vs 10.4% for non-overtime | **×2.9 risk** |
| **First-year tenure** | 34.5% of new hires leave within the year | **×2.1 vs avg** |
| **Sales Representative role** | 39.8% attrition rate | **×2.5 vs avg** |
| **Compensation** | Employees who left earned €2,046 less/month on average | Consistent across all job levels |

---

## 🏗️ Project structure

```
HR-Analytics-Analysis/
├── README.md
├── requirements.txt
├── data/
│   └── hr_employee_attrition.csv          # 1,470 rows, IBM HR Attrition dataset
├── notebooks/
│   ├── 01_data_quality_audit.ipynb        # Completeness, uniqueness, validity, consistency
│   ├── 02_eda_attrition.ipynb             # SQL (DuckDB) + visualizations
│   └── 03_insights_recommendations.ipynb  # 3 prioritized actions with quantified ROI
├── sql/
│   ├── 01_attrition_overview.sql          # Attrition by department × job role
│   ├── 02_tenure_analysis.sql             # Attrition by tenure bucket
│   ├── 03_overtime_impact.sql             # Overtime impact crossed with job role
│   ├── 04_compensation_gap.sql            # Salary gap between stayed and left
│   └── 05_risk_segments.sql               # Composite risk scoring
└── outputs/
    ├── attrition_by_role.png
    ├── attrition_by_tenure.png
    └── attrition_overtime.png
```

---

## 🔍 Methodology

### Notebook 1 — Data Quality Audit
A structured check before any analysis: completeness, uniqueness of primary keys, value range validity, cross-column consistency, and constant column detection. **Go/no-go conclusion** at the end.

### Notebook 2 — EDA
**SQL-first approach** using DuckDB on top of pandas DataFrames. Each business question is answered with a clean aggregation query, then visualized.

The five analytical lenses applied:
1. Overall attrition rate (headline number)
2. By department & job role
3. By tenure bucket (the "tenure cliff")
4. By overtime behavior
5. Compensation gap between leavers and stayers

The notebook ends with a **composite risk profile** combining tenure × overtime to show how risk concentrates.

### Notebook 3 — Insights & Recommendations
Translates the EDA into **three actionable interventions**, each with:
- The finding it addresses
- The target population
- An order-of-magnitude estimate of avoidable departures
- An estimated annual saving (based on €50k average replacement cost)

---

## 💡 The three recommendations

### 1. Cap and review overtime for at-risk roles
**Target:** ~416 employees doing overtime
**Estimated avoided departures:** 50-60/year
**Estimated savings:** ~€2.5M/year

### 2. Structured first-year retention program
**Target:** ~171 new hires (≤1 year tenure)
**Estimated avoided departures:** 30-35/year
**Estimated savings:** ~€1.75M/year

### 3. Compensation review for Sales Representatives
**Target:** ~83 Sales Reps (highest-attrition role at 40%)
**Estimated avoided departures:** ~20/year
**Estimated savings:** ~€1M/year

**Combined potential impact: €4-5M/year** (30-40% reduction in attrition cost)

---

## 🛠️ Stack

- **Python 3.10+** — pandas, matplotlib, seaborn
- **DuckDB** — embedded SQL engine for fast analytical queries on DataFrames
- **Jupyter** — three structured notebooks, fully reproducible

---

## ▶️ Reproduce locally

```bash
# 1. Clone the repo
git clone https://github.com/David9893-Data/HR-Analytics-Analysis.git
cd HR-Analytics-Analysis

# 2. Install dependencies
pip install -r requirements.txt

# 3. Run the notebooks in order
jupyter notebook
# Open notebooks/01_data_quality_audit.ipynb
# Then 02_eda_attrition.ipynb
# Then 03_insights_recommendations.ipynb
```

---

## 📝 Notes on methodology

This analysis is **descriptive**, not predictive. The estimated savings assume that the observed
correlations (overtime / tenure / compensation × attrition) reflect causal mechanisms — which is never
guaranteed without a controlled experiment.

The recommended next step would be to **A/B test** one of the three interventions on a subset of teams
over 6 months and measure the difference in retention.

The €50k replacement cost is a conservative industry estimate (sources: SHRM, Gallup); actual costs
vary between 50% and 200% of annual salary depending on the role.

---

## 📬 Contact

David Merilus — Data Analyst / Analytics Engineer
[LinkedIn](https://www.linkedin.com/in/david-merilus) · merilusdavid@gmail.com

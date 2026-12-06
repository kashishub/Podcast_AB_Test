# Podcast Video-First Discovery Feed — A/B Testing Analysis

## Project Overview

This project evaluates whether introducing muted autoplay video previews in a podcast discovery feed improves user engagement compared with traditional static cover art.

The analysis follows a structured A/B testing workflow, covering data cleaning, experiment validation, user-level metric calculation, statistical testing, guardrail monitoring, and business recommendations.

**Note:** This is an independent portfolio/internship case study based on a Spotify-style product scenario. It is not an official Spotify experiment.

## Experiment Details

| Parameter | Description |
|---|---|
| Experiment ID | EXP-PODVID-014 |
| Experiment Duration | 14 days |
| Start Date | 03 March 2025 |
| End Date | 16 March 2025 |
| Total Enrolled Users | 2,000 |
| Control Group | Static podcast cover art |
| Treatment Group | Muted autoplay video previews |
| Allocation | Approximately 50/50 |

## Business Objective

Determine whether video-first podcast previews increase podcast listening engagement without negatively affecting other important product metrics.

## Tools & Technologies

- **Python:** Data cleaning, analysis, statistical testing
- **Pandas & NumPy:** Data manipulation
- **SciPy:** Hypothesis testing
- **Statsmodels:** Statistical power and MDE analysis
- **SQLite & SQL:** Data aggregation and user-level analysis
- **Matplotlib & Seaborn:** Data visualization
- **Jupyter Notebook:** Analysis workflow

## Project Workflow

1. **Data Audit & Cleaning**
   - Identified duplicate user-day records.
   - Removed orphan activity records.
   - Removed impossible podcast listening durations.
   - Standardized region names.
   - Exported cleaned datasets and a cleaning log.

2. **Experiment Validation**
   - Sample Ratio Mismatch (SRM) check.
   - Randomization balance checks.
   - Region, premium status, and account-age comparisons.

3. **User-Level Analysis**
   - Aggregated daily activity into user-level metrics.
   - Used a LEFT JOIN approach to retain enrolled users.
   - Calculated average daily podcast listening minutes and secondary metrics.

4. **Statistical Analysis**
   - Welch's independent samples t-test.
   - 95% confidence interval.
   - Relative lift and Cohen's d.
   - Mann–Whitney U robustness test.
   - Bootstrap confidence interval.
   - Bonferroni correction for secondary metrics.

5. **Guardrail Analysis**
   - App crashes.
   - Music listening minutes.
   - Active-day rate.

6. **Exploratory Segment Analysis**
   - Region.
   - Premium status.

7. **Power & MDE Analysis**
   - Estimated minimum detectable effect.
   - Compared observed effect against the MDE.

## Key Findings

### Primary Metric: Average Daily Podcast Listening Minutes

| Metric | Result |
|---|---:|
| Control Mean | 10.3483 min/day |
| Treatment Mean | 11.4238 min/day |
| Absolute Difference | +1.0755 min/day |
| Relative Lift | +10.39% |
| Welch's t-test p-value | 0.0149 |
| 95% Confidence Interval | [0.210, 1.941] |
| Cohen's d | 0.1093 |

The treatment group showed a statistically significant increase in average daily podcast listening minutes using Welch's t-test. However, the effect size was small.

### Secondary Metric Findings

- Feed clicks increased in the treatment group.
- Podcast listening days showed a statistically significant increase after Bonferroni correction.
- Podcast listener rate, podcast listening share, and active-day rate did not show statistically significant differences.

### Guardrail Findings

- App crashes showed a potential negative signal in the treatment group.
- Music listening minutes showed no statistically significant evidence of harm.
- Active-day rate did not show evidence of a decline.
- Premium cancellation could not be evaluated because billing data was not available.

### Power & MDE

The estimated Minimum Detectable Effect was approximately **1.1195 minutes/day**, while the observed treatment effect was approximately **1.0755 minutes/day**.

The observed effect was slightly below the estimated MDE.

## Conclusion & Recommendation

The treatment group demonstrated a positive and statistically significant improvement in the primary metric under Welch's t-test.

However, the effect size was small, the observed effect was below the estimated MDE, and the app-crash guardrail showed a potential harm signal. The Mann–Whitney U test also did not reach statistical significance.

**Recommendation: ITERATE**

Further investigation of app crashes and a larger or longer experiment are recommended before considering a full rollout.

## Project Structure

```text
Podcast_AB_Test/
│
├── data/
│   ├── raw/
│   │   ├── users_experiment_map.csv
│   │   └── daily_user_activity.csv
│   │
│   └── processed/
│       ├── users_clean.csv
│       └── activity_clean.csv
│
├── notebooks/
│   ├── 01_data_audit.ipynb
│   ├── 02_experiment_validation.ipynb
│   ├── 03_user_level_analysis.ipynb
│   └── outputs/
│       └── [Notebook-generated outputs]
│
├── sql/
│   └── analysis.sql
│
├── Power BI dashboard/
│   └── Podcast_AB_Test_Dashboard.pbix
│
├── outputs/
│   └── cleaning_log.csv
│
├── Executive_Summary.md
├── Executive_Summary.pdf
└── README.md
```

## How to Run the Project

1. Clone or download this repository.
2. Install Python and Jupyter Notebook.
3. Install the required libraries:

```bash
pip install pandas numpy scipy statsmodels matplotlib seaborn jupyter
```

4. Open the project folder in VS Code.
5. Run the notebooks in the following order:

   - `01_data_audit.ipynb`
   - `02_experiment_validation.ipynb`
   - `03_user_level_analysis.ipynb`

6. Review the SQL analysis and executive summary.

## Skills Demonstrated

- Product Analytics
- A/B Testing
- Exploratory Data Analysis
- Data Cleaning
- SQL Data Analysis
- Hypothesis Testing
- Statistical Significance
- Confidence Intervals
- Experiment Validation
- Guardrail Monitoring
- Business Recommendations

---

**Project Type:** Product Analytics / A/B Testing  
**Status:** Analysis Completed — Recommendation: Iterate
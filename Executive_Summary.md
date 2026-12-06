# Executive Summary
## Podcast Video-First Discovery Feed A/B Test

**Experiment ID:** EXP-PODVID-014  
**Project:** Product Analytics / A/B Testing  
**Experiment Period:** 3 March – 16 March 2025

### 1. Objective and Experiment Design

The objective was to evaluate whether replacing static podcast cover art with muted autoplay video previews improves podcast listening engagement.

A 14-day randomized experiment included 2,000 users:
- **Control:** Existing static cover-art feed (1,015 users).
- **Treatment:** Video-first discovery feed (985 users).

The primary hypothesis was that the video-first experience would increase average daily podcast listening minutes per user.

### 2. Primary Metric Results

| Metric | Control | Treatment |
|---|---:|---:|
| Average daily podcast minutes | 10.35 | 11.42 |

- **Absolute improvement:** +1.0755 minutes/day
- **Relative lift:** +10.39%
- **95% confidence interval:** +0.210 to +1.941 minutes/day
- **Welch's t-test p-value:** 0.0149
- **Cohen's d:** 0.1093

The primary metric showed a statistically significant positive improvement, with a small effect size.

### 3. Secondary Metrics

- Feed clicks per user-day increased from 0.6881 to 0.9860.
- Podcast listening days increased from 6.72 to 6.99.
- Podcast listener rate showed no significant difference.
- Podcast share of listening and active-day rate showed no significant differences after multiple-testing correction.

### 4. Guardrail Results

**App crashes:** Increased from 0.0161 to 0.0191 per user-day, approximately an 18.6% relative increase. The one-sided p-value was 0.0318. This breaches the PRD's crash guardrail threshold.

**Music listening:** No meaningful decline was observed; the relative decrease was below the PRD's 3% threshold.

**Active-day rate:** No evidence of a decline was observed.

**Premium cancellations:** Could not be evaluated because billing data was not provided.

### 5. Experiment Quality and Limitations

- Sample Ratio Mismatch check passed (p = 0.5023).
- Region balance showed a statistically significant imbalance (p = 0.0257), which should be considered when interpreting results.
- Premium Status and Account Age balance checks showed no significant differences.
- Data cleaning addressed duplicate user-days, orphan records, impossible values, missing podcast minutes, and inconsistent region formatting.
- Mann–Whitney testing was not significant at the 5% level (p = 0.0578), while bootstrap analysis supported a positive mean difference.
- The estimated MDE was 1.1195 minutes/day, slightly above the observed improvement of 1.0755 minutes/day.

### 6. Final Recommendation: ITERATE

The video-first feed produced a statistically significant improvement in the primary metric and increased feed engagement. However, the app crash guardrail was breached.

**Recommendation:** Do not roll out globally yet. Investigate and reduce the increase in app crashes, then conduct a follow-up experiment to validate the engagement improvement and confirm that the crash issue has been resolved.

Premium cancellation rate should also be monitored using billing data in the next experiment.

---

**Tools Used:** Python, Pandas, NumPy, SciPy, Statsmodels, SQL (SQLite), Jupyter Notebook.
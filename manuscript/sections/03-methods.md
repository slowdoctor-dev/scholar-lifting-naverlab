## Methods

### Study Design

This was a cross-sectional time series analysis of age-stratified internet search behavior, reported following the Strengthening the Reporting of Observational Studies in Epidemiology (STROBE) guidelines [18]. As the study used publicly available, aggregate, anonymized search data with no individual-level information, institutional review board review was not required.

### Ethical Considerations

This study exclusively analyzed publicly available, aggregate, anonymized search trend data. No individual-level data were collected and no participants were enrolled, so ethical approval and informed consent were not applicable.

### Data Sources

#### Primary: Naver DataLab Search Trend API

Data were collected through the Naver DataLab Search Trend API (endpoint: https://openapi.naver.com/v1/datalab/search) using application credentials obtained through Naver Developers. The study period was January 2016 to December 2025 (120 months), with monthly time resolution. The API returns a relative search volume index (RSV; range, 0–100) that is independently normalized within each query's parameter set (period × age × gender) [15]. This independent normalization means that RSV values from queries with different age or gender parameters cannot be directly compared in absolute terms — a methodological constraint addressed in our analytic design. [REF?: The API documents Naver capabilities and independent normalization, not worldwide exclusivity.]

#### Secondary: Google Trends

Google Trends data were retrieved for the worldwide region (not filtered to South Korea) for the same study period (January 2016 to December 2025). Three English-language keywords were queried: "prejuvenation," "preventive botox," and "baby botox." These data served as contextual triangulation — documenting the global emergence of prejuvenation-related search terminology against which the Korean age-stratified findings could be compared. [REF?: Submission blocker: the repository does not establish whether the committed GT files are API observations or simulation-fallback output. No GT empirical conclusion is validated until provenance is recovered or a documented recollection is approved.]

### Keyword Selection

Six keyword groups were defined based on the major non-surgical lifting modalities available in South Korea, validated against Naver autocomplete suggestions and clinical terminology (Table 1). Within each group, keywords sharing the same brand or procedure were combined using the Naver API's keyword array feature, which returns a single aggregated RSV for the group.

**Table 1. Keyword Groups for Naver DataLab Queries**

| Group | Group name | Keywords | Modality |
|-------|-----------|----------|----------|
| 1 | 실리프팅 (Thread lifting) | 실리프팅, 실리프팅시술 | Thread lifting |
| 2 | 울쎄라 (Ulthera) | 울쎄라, 울쎄라피프라임 | HIFU (premium) |
| 3 | 슈링크 (Shrink) | 슈링크, 슈링크유니버스 | HIFU (value) |
| 4 | 써마지 (Thermage) | 써마지, 써마지FLX | RF (premium) |
| 5 | 인모드 (InMode) | 인모드, 인모드포마 | RF (value) |
| 6 | 리프팅시술 (Lifting procedure) | 리프팅시술 | Generic category |

### Age Group Definitions

Naver API age codes 3 through 11 (ages 19–60+ years) were included; codes 1 (0–12 years) and 2 (13–18 years) were excluded as clinically irrelevant. Age codes were grouped into 3 analytic categories: Young (codes 3–5; ages 19–34 years), Middle (codes 6–7; ages 35–44 years), and Traditional (codes 8–11; ages 45–60+ years).

### Data Collection

For each of the 6 keyword groups, API calls were made for each of 10 conditions (all-age plus 9 individual age codes) across 3 gender conditions (all, female, male), yielding 180 primary API calls. We defined API call success as an HTTP 200 response returning a valid JSON payload; data completeness was further assessed by computing the percentage of expected monthly observations (120 per keyword × age code × gender cell) that contained nonzero RSV values. All 180 API calls succeeded at the HTTP level. Five of 6 keywords returned complete 120-month series across all 27 age-code × gender cells (100% completeness). InMode (인모드) had 90.3% completeness (2925 of 3240 expected cell-month observations), with 315 missing data points concentrated in 2016–2017, consistent with minimal pre-launch search volume (Supplementary Table S5). An additional 3 calls retrieved Google Trends data for the global prejuvenation keywords. Requests were rate-limited to an interval of at least 1.2 seconds between calls.

### Statistical Analysis

#### Approach A: Interaction Model (Primary Analysis)

Because Naver RSV is independently normalized within each query's age parameter, direct cross-age comparison of absolute RSV values is not valid. Instead, we compared the rate of change (slope) of RSV over time between age groups using an interaction model: [CHECK?: This comparison still depends on query-specific scale factors: if RSV_a = c_a × volume_a, its slope is c_a times the volume slope. A difference of independently scaled slopes is not an identified difference in relative search growth. No reanalysis was performed in this pass.]

> RSV_it = β₀ + β₁·Time + β₂·Young + β₃·(Time × Young) + Σγ_m·Month_m + ε_it

where RSV_it is the monthly RSV for a given keyword; Time is months 1 through 120; Young equals 1 for the 19–34-year age group and 0 for the 45+ group; Month_m represents 11 seasonal dummy variables (January as reference); and β₃ is the coefficient of interest. The interpretation depends on the combination of β₁ (baseline trend for the Traditional group) and β₃ (differential growth rate for the Young group):

- β₁ > 0 and β₃ > 0: Broadening — both groups grow, young faster
- β₁ ≤ 0 and β₃ > 0: Displacement — young grows, traditional stagnates
- β₁ > 0 and β₃ < 0: Maturation — both groups grow, traditional faster
- β₁ ≤ 0 and β₃ < 0: Contraction — both decline, young declines faster [CHECK?: The Young slope is β₁ + β₃. β₁ > 0 and β₃ < 0 alone do not show both groups grow; β₁ ≤ 0 and β₃ > 0 alone do not show the Young group grows. These labels need revision using each slope and its uncertainty.]

Newey-West heteroscedasticity and autocorrelation consistent (HAC) standard errors with 12 lags were used. The model was fitted separately for each keyword group. Multiple comparisons across 6 keyword tests were controlled using the Benjamini-Hochberg false discovery rate (FDR) correction at q < 0.05. Model diagnostics included the Durbin-Watson (DW) statistic and Ljung-Box Q test at 12 lags to assess residual autocorrelation.

#### Approach B: Age-Group Proportional Share (Exploratory Analysis)

As a secondary, exploratory analysis, we estimated the relative contribution of each age group to total search interest by computing the within-year proportional share:

> Proportion(age_a, year_y) = mean_monthly_RSV(age_a, year_y) / Σ_all_ages mean_monthly_RSV(age, year_y)

The Young-to-Traditional Ratio (YTR = Proportion_Young / Proportion_Traditional) was computed annually and tested for linear trend using ordinary least squares regression on year. A YTR greater than 1.0 indicates youth dominance; a YTR less than 1.0 indicates traditional-demographic dominance. **Important caveat:** Because Naver RSV is independently normalized within each age-specific query, the absolute scale of RSV values is not directly comparable across age groups. Summing or ratioing these values assumes comparable scaling — a strong assumption that is unlikely to hold exactly. Approach B results should therefore be interpreted as descriptive and directional rather than as precisely estimated effect sizes. The primary inferential conclusions of this study rest on Approach A, which avoids cross-age absolute comparisons by testing within-age temporal trends. [CHECK?: Neither the ratio threshold of 1 nor its direction identifies age dominance under unknown age-specific scales. Approach A also compares scaled slopes and does not remove this limitation.]

#### Sensitivity Analyses

Three sensitivity analyses were conducted to assess robustness of the primary Approach A results. First, Prais-Winsten generalized least squares (GLS) estimation with iterative first-order autoregressive [AR(1)] correction was applied as an alternative to Newey-West HAC standard errors, to verify that findings were not driven by residual autocorrelation structure. Second, the seasonal dummy variables were replaced with Fourier terms (2 sine-cosine pairs at annual and semiannual frequencies) to confirm that seasonal adjustment specification did not influence the key β₃ estimates. Third, to address the primary threat of differential platform migration by age, we conducted a scenario-based sensitivity analysis in which Young (19–34) RSV values were inflated by correction factors of (1 + r)^(year − 2016), where r = 0.03, 0.05, or 0.07 (representing 3%, 5%, or 7% annual attrition of young users from Naver). The interaction model was re-fitted under each scenario to determine the attrition rate at which the maturation finding would reverse or become nonsignificant.

#### Additional Analyses

1. **Procedure-specific comparison:** β₃ values across 6 keywords, visualized as a forest plot, to identify which modalities show the strongest age-demographic shift.
2. **Gender stratification:** Approach A fitted separately for female and male searchers to test whether the maturation pattern differs by gender. Naver categorizes users by self-reported profile gender; we use "gender" rather than "sex" throughout.
3. **Joinpoint regression:** Segmented linear regression applied to the mean YTR time series to detect inflection points, testing 0, 1, and 2 joinpoints with model selection by the Bayesian information criterion (BIC). To quantify uncertainty in joinpoint locations, a residual bootstrap procedure (2000 resamples) was used to estimate 95% confidence intervals for each joinpoint and the frequency with which each model complexity (0, 1, or 2 joinpoints) was selected. As a sensitivity check against overfitting with 10 annual data points, the joinpoint analysis was repeated using 120 monthly YTR values.
4. **Google Trends contextual comparison:** Descriptive analysis of global Google Trends RSV for "prejuvenation," "preventive botox," and "baby botox" to document the temporal emergence of the global prejuvenation narrative. These data serve as contextual background rather than as an external validation of the Naver age-stratified findings, since Google Trends does not provide age-stratified data and therefore cannot directly confirm or refute the age-specific patterns observed in Naver.

All analyses were performed using Python 3.11 (pandas 3.0, statsmodels 0.14, scipy 1.17). Two-sided P < .05 was considered significant unless otherwise specified. [CHECK?: The verification environment is Python 3.12; the stated historical Python 3.11 environment has not been recovered. Isolated reproduction differs only at floating-point precision in numeric tables; figure rendering also differs.]

---


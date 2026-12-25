# univariate-timeseries-arma-arima-analysis
Exploratory analysis, ACF/PACF diagnostics, Ljung-Box testing, and ARIMA / MA vs. ARMA model comparison.
# Univariate Time Series Analysis of Daily Stock Market Returns (CRSP Value-Weighted Index) 

## Overview
This project performs exploratory analysis, autocorrelation testing, linear time series modeling, and residual diagnostics on **`vw`**, the daily simple returns of the value-weighted stock market index (`d.ibmvwew6202` dataset, 10,000+ trading days). Using **R**, candidate **AR**, **MA**, and **ARMA** specifications are estimated via Maximum Likelihood and compared using AIC and Ljung-Box white-noise diagnostics.

## Key Exploratory Findings
- **Descriptive Statistics:** Mean = `0.000436`, SD = `0.008881`, Variance = `0.000079`, Min = `-0.1714`, Max = `0.0866`.
- **Distribution Shape:** Negative skewness (`-0.7916`) and high excess kurtosis (`19.0024`), indicating heavy tails and asymmetric downside risk typical of daily equity returns.
- **Volatility Structure:** Notable extreme negative outlier around observation ~6,500 and visibly higher volatility clustering after observation ~7,000.
- **Autocorrelation:** ACF/PACF plots show a significant spike at lag 1, confirmed by the Ljung-Box test on raw returns (`p = 2.2e-16 < 0.05`).

## Model Comparison & Diagnostics
All candidate models were evaluated using Akaike Information Criterion (**AIC**) and the **Ljung-Box test** (`lag = 10`) on residuals:

| Model | AIC | Residual Ljung-Box p-value |
| :--- | :---: | :---: |
| **AR(2) / ARIMA(2,0,0) with mean** | **-67,585.75** | **0.9364** |
| MA(2) / ARIMA(0,0,2) | -67,585.53 | 0.9247 |
| ARMA(1,1) / ARIMA(1,0,1) | -67,585.42 | 0.9510 |
| MA(6) / ARIMA(0,0,6) | -67,580.26 | — |
| ARMA(5,3) / ARIMA(5,0,3) | -67,574.10 | — |
| ARIMA(2,0,0) (restricted, no intercept) | -67,568.04 | 0.9323 |

- **Selected Model:** **AR(2) with intercept** achieved the lowest AIC (`-67,585.75`):
  $$r_t = 0.0004 + 0.1443 r_{t-1} - 0.0330 r_{t-2} + a_t, \quad \hat{\sigma}^2 = 7.724 \times 10^{-5}$$
- **Residual Verification:** The Ljung-Box test (`p = 0.9364`) fails to reject the null hypothesis of no serial correlation, confirming the residuals behave as white noise in the mean equation.

## Limitations & Next Steps
While AR(2) adequately captures linear dependence in the conditional mean, the return series exhibits clear **volatility clustering** and **heavy tails** (`kurtosis = 19.00`). Extending this analysis with **ARCH/GARCH** conditional variance models would be a natural next step for forecasting risk and Value-at-Risk (VaR).

## Repository Contents
- `report/` – Complete PDF report with plots, hypothesis tests, and interpretation.
- `code/` – R script (`fBasics` and base `stats` packages) reproducing all results.

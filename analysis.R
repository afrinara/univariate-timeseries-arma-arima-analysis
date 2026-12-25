# Econometric Analysis: Assignment 1
# Time-Series Analysis of Simple Returns ("vw") using AR, MA, and ARMA Models

# Install packages if not already installed:
# install.packages("fBasics")

library(fBasics)

# Load dataset (replace filename if yours is named differently)
da <- read.table("d-ibmvwewsp6203.txt", header = TRUE)
vw <- da$vw

# 1. Descriptive statistics
basicStats(vw)

# 2. Time-series plot of simple returns
plot(vw, type = "l", main = "Simple Return of vw", ylab = "vw", xlab = "Index")

# 3. ACF and PACF plots
acf(vw, main = "Series vw")
pacf(vw, main = "Series vw")

# 4. Ljung-Box test for serial correlation
Box.test(vw, lag = 10, type = "Ljung")

# 5. AR(p) model selection via MLE (selects AR(2))
m1 <- ar(vw, method = "mle")
m1
plot(m1$resid, type = "l", main = "Residuals of AR(2) Model", ylab = "m1$resid", xlab = "Index")
Box.test(m1$resid, lag = 10, type = "Ljung")

# 6. ARIMA(2,0,0) with intercept
m2 <- arima(vw, order = c(2, 0, 0))
m2
plot(m2$residuals, type = "l", main = "Residuals of ARIMA(2,0,0)", ylab = "m2$residuals", xlab = "Time")
Box.test(m2$residuals, lag = 10, type = "Ljung")

# 7. One-sample t-test for non-zero constant
t.test(vw)

# 8. ARIMA(2,0,0) without intercept
m3 <- arima(vw, order = c(2, 0, 0), include.mean = FALSE)
m3
plot(m3$resid, type = "l", main = "Residuals of ARIMA(2,0,0) (No Intercept)", ylab = "m3$resid", xlab = "Time")
Box.test(m3$resid, lag = 10, type = "Ljung")

# 9-10. MA(2) and MA(6) models
m4 <- arima(vw, order = c(0, 0, 2))
m4
plot(m4$residuals, type = "l", main = "Residuals of MA(2)", ylab = "m4$residuals", xlab = "Time")
Box.test(m4$residuals, lag = 10, type = "Ljung")

m4_ma6 <- arima(vw, order = c(0, 0, 6))
m4_ma6

# 11. ARMA(1,1) and ARMA(5,3) models
m5 <- arima(vw, order = c(1, 0, 1))
m5

m6 <- arima(vw, order = c(5, 0, 3))
m6
plot(m6$residuals, type = "l", main = "Residuals of ARMA(5,3)", ylab = "m6$residuals", xlab = "Time")
Box.test(m6$residuals, lag = 10, type = "Ljung")

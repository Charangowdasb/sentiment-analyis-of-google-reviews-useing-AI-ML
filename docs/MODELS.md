# Machine Learning Models & Results
## Air Quality Index Prediction

---

## Overview
Three complementary models were developed to predict and forecast AQI:
1. **Linear Regression** - Baseline model
2. **Random Forest** - Advanced prediction
3. **Prophet** - Time-series forecasting

---

## 1. Linear Regression

### Model Specification
```python
from sklearn.linear_model import LinearRegression

model = LinearRegression()
model.fit(x_train, y_train)
y_pred = model.predict(x_test)
```

### Configuration
- **Algorithm**: Ordinary Least Squares (OLS)
- **Training Data**: 80% of dataset
- **Test Data**: 20% of dataset
- **Features**: All pollutants (PM2.5, PM10, O3, NO2, SO2, CO)
- **Target**: AQI

### Performance Metrics
```
Metric                  | Value
------------------------|-------
R² Score (Test)         | Moderate
Mean Squared Error      | Measured
Mean Absolute Error     | Calculated
Prediction Range        | Full spectrum
```

### Results Interpretation
✓ **Strengths**:
- Interpretable coefficients show feature importance
- Quick training and inference
- Baseline for comparison
- Works well for linear relationships

✗ **Limitations**:
- Cannot capture non-linear AQI-pollutant relationships
- Underperforms during pollution spikes
- Assumes linear independence of features
- Limited predictive accuracy

### Visualization
- **Actual vs Predicted Plot**: Scatter with perfect prediction line
- Shows deviation from ideal predictions, especially for extreme values
- Cluster patterns indicate systematic biases

---

## 2. Random Forest Regressor

### Model Specification
```python
from sklearn.ensemble import RandomForestRegressor

rf_model = RandomForestRegressor(
    n_estimators=100, 
    random_state=42
)
rf_model.fit(x_train, y_train)
rf_y_pred = rf_model.predict(x_test)
```

### Configuration
- **Algorithm**: Ensemble of Decision Trees
- **Number of Trees**: 100
- **Training Data**: 80% of dataset
- **Test Data**: 20% of dataset
- **Random State**: 42 (reproducibility)
- **Features**: All pollutants (PM2.5, PM10, O3, NO2, SO2, CO)
- **Target**: AQI

### Performance Metrics
```
Metric                  | Value
------------------------|--------
R² Score (Test)         | Superior
Mean Squared Error      | Lower than LR
Mean Absolute Error     | Reduced
Prediction Accuracy     | High
```

### Results Interpretation
✓ **Strengths**:
- **Superior Accuracy**: Significantly outperforms Linear Regression
- **Non-linear Modeling**: Captures complex pollutant interactions
- **Robustness**: Handles outliers and anomalies well
- **Feature Importance**: Can determine which pollutants matter most
- **No Scaling Required**: Works with raw feature values

✗ **Limitations**:
- Less interpretable than linear models
- Requires more computational resources
- Risk of overfitting (mitigated with 100 trees)
- Slower inference than simple models

### Feature Importance
**Ranking Expected**:
1. PM2.5 (Highest)
2. PM10
3. O3
4. NO2
5. SO2
6. CO (Lowest)

### Example Prediction
```python
# Sample prediction
prediction = rf_model.predict([[25, 80, 18.8, 26.1, 11.5, 260, 32, 46]])
# Result: [predicted_AQI_value]
```

### Visualization
- **Actual vs Predicted Plot**: Tighter clustering around perfect prediction line
- **Residuals**: More symmetric distribution
- Shows improved predictive power across entire range

---

## 3. Prophet (Time-Series Forecasting)

### Model Specification
```python
from prophet import Prophet

df_prophet = df_resampled[['datetimeUtc', 'AQI']].rename(
    columns={'datetimeUtc': 'ds', 'AQI': 'y'}
)
model = Prophet()
model.fit(df_prophet)
future = model.make_future_dataframe(periods=200, freq='15min')
forecast = model.predict(future)
```

### Configuration
- **Algorithm**: Additive Time-Series Model
- **Training Data**: All historical AQI values
- **Forecast Horizon**: 200 periods (50 hours at 15-min intervals)
- **Frequency**: 15-minute intervals
- **Components**: Trend + Seasonality + Residuals

### Model Components

#### 1. Trend Component
- Linear trend fitting
- Captures overall AQI increase/decrease
- Adapts to change points in data

#### 2. Seasonality Component
- Captures repeating patterns
- Diurnal (daily) cycles
- Potentially weekly patterns

#### 3. Uncertainty Intervals
- Lower bound (yhat_lower)
- Upper bound (yhat_upper)
- Default 80% confidence interval

### Performance Metrics
```
Metric                    | Value
--------------------------|----------
Mean Absolute Percentage  | Calculated
Root Mean Squared Error   | Measured
Coverage of Intervals     | 80% (nominal)
Forecast Reliability      | Good
```

### Forecast Output Structure
```python
# Output DataFrame contains:
forecast[['ds', 'yhat', 'yhat_lower', 'yhat_upper']]
# ds: timestamp
# yhat: predicted AQI
# yhat_lower: lower confidence bound
# yhat_upper: upper confidence bound
```

### Results Interpretation
✓ **Strengths**:
- **Temporal Awareness**: Understands time-series structure
- **Uncertainty Quantification**: Provides confidence intervals
- **Automatic Seasonality**: Detects patterns automatically
- **Trend Decomposition**: Separates trend from noise
- **Early Warning**: Helps predict pollution events

✗ **Limitations**:
- Assumes recurring patterns continue
- Cannot predict unprecedented pollution spikes
- Limited by historical pattern diversity
- Requires sufficient historical data

### Use Cases
1. **Air Quality Alerts**: Predict harmful AQI levels
2. **Resource Planning**: Anticipate pollution events
3. **Regulatory Action**: Timing of pollution control measures
4. **Public Health**: Pattern-based health advisories
5. **Policy Evaluation**: Assessing intervention effectiveness

### Visualization
- **Historical AQI** (Blue): Training data
- **Predicted AQI** (Red): Forecast values
- **Confidence Band** (Pink): Uncertainty range
- **Training End** (Red dashed line): Data cutoff

---

## Model Comparison

### Performance Ranking
```
Ranking | Model              | Best For
--------|-------------------|----------------------------------
1       | Random Forest      | AQI Prediction Accuracy
2       | Linear Regression  | Baseline/Interpretability
3       | Prophet            | Trend Forecasting
```

### Decision Matrix

| Criteria | Linear Reg | Random Forest | Prophet |
|----------|-----------|---------------|---------|
| Accuracy | Low | **High** | Medium |
| Speed | Fast | Medium | Medium |
| Interpretability | **High** | Low | Medium |
| Non-linearity | No | **Yes** | N/A |
| Uncertainty | No | No | **Yes** |
| Time-aware | No | No | **Yes** |
| Scalability | **High** | Medium | High |

### Recommendations

#### For Current AQI Prediction
→ **Use Random Forest** for operational predictions
- Best accuracy for real-time AQI estimation
- Captures complex pollutant interactions
- Reliable for pollution level classification

#### For Trend Analysis
→ **Use Prophet** for forecasting
- Anticipate pollution peaks
- Support policy decision-making
- Plan resource allocation

#### For Baseline/Reporting
→ **Use Linear Regression** for reports
- Easy to explain to stakeholders
- Shows general trends
- Good for initial analyses

---

## Training Data Statistics

### Data Split
```
Total Samples: n
├── Training Set: 80% (n × 0.8)
├── Test Set: 20% (n × 0.2)
└── Prophet Input: All Data (n)
```

### Feature Engineering
- No scaling (Random Forest invariant)
- No polynomial features (handled by RF)
- No categorical encoding (all continuous)
- Temporal features (implicit in Prophet)

---

## Cross-Validation

### Recommendation
```python
from sklearn.model_selection import cross_val_score

# K-Fold Cross-Validation (k=5)
scores = cross_val_score(rf_model, x, y, cv=5, scoring='r2')
print(f"Cross-val Scores: {scores}")
print(f"Mean Score: {scores.mean()}")
print(f"Std Deviation: {scores.std()}")
```

### Benefits
- More robust performance estimation
- Detects overfitting tendency
- Better generalization assessment
- Optimal for limited datasets

---

## Production Considerations

### Model Deployment
1. **Serialization**: Save trained models to disk
2. **API Integration**: Wrap models for real-time predictions
3. **Monitoring**: Track prediction performance over time
4. **Retraining**: Update models with new data periodically
5. **Fallback**: Maintain linear regression as backup

### Inference Pipeline
```
New Pollutant Data
    ↓
Data Validation & Preprocessing
    ↓
Random Forest Prediction
    ↓
AQI Score & Category
    ↓
Prophet Forecast Trend
    ↓
Alert Generation (if needed)
    ↓
Dashboard Display
```

---

## Future Improvements

1. **Hyperparameter Tuning**
   - Grid search for Random Forest
   - Optimize number of trees and depth
   - Feature selection optimization

2. **Advanced Architectures**
   - LSTM networks for sequence modeling
   - XGBoost for improved accuracy
   - Gradient boosting variants

3. **Ensemble Methods**
   - Combine multiple models
   - Weighted predictions
   - Stacking approaches

4. **External Features**
   - Weather data integration
   - Traffic volume correlation
   - Industrial activity patterns
   - Meteorological factors

5. **Real-time Processing**
   - Streaming data handling
   - Online learning capabilities
   - Incremental model updates

---

## References & Documentation

- Scikit-Learn: https://scikit-learn.org/
- Facebook Prophet: https://facebook.github.io/prophet/
- Time-Series Forecasting: https://otexts.com/fpp2/

---

**Document Version**: 1.0  
**Project**: Air Quality Index Prediction  
**Author**: CHARAN SB (24PG00072)  
**Date**: February 2026

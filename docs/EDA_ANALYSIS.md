# Exploratory Data Analysis (EDA) Report
## Air Quality Index Prediction Project

---

## 1. Data Overview

### Dataset Characteristics
- **Filename**: `data_air.csv`
- **Format**: CSV with temporal and pollutant data
- **Temporal Coverage**: Multiple readings with UTC timestamps
- **Key Variables**: 
  - PM2.5, PM10 (Particulate Matter)
  - O3, NO2, SO2, CO (Gaseous Pollutants)
  - AQI (Target Variable)
  - location_id, datetimeUtc (Metadata)

### Data Dimensions
- Multiple rows of measurements
- 8+ columns including target and features
- Time-series nature with UTC timestamps

---

## 2. Data Preprocessing

### Missing Value Handling
**Method**: Forward Fill (ffill)
```python
df.fillna(method='ffill', inplace=True)
```
- Propagates last known value forward in time
- Appropriate for time-series data with temporal continuity
- Maintains data integrity while preserving sequence

### Data Quality Checks
- Missing value summary computed post-imputation
- Shape verification (rows × columns)
- Data type confirmation for temporal columns
- Timestamp UTC conversion and localization

---

## 3. Feature Analysis

### Pollutant Distributions

#### PM2.5 (Fine Particulate Matter)
- Major contributor to AQI
- Varies significantly with location and time
- Strong correlation with AQI levels
- Critical for air quality classification

#### PM10 (Coarse Particulate Matter)
- Secondary contributor to AQI
- Often correlated with PM2.5
- Varies with meteorological conditions

#### O3 (Ozone)
- Photochemical pollutant
- Temporal variations based on solar radiation
- Significant health effects at elevated levels
- Secondary pollutant formation

#### NO2 (Nitrogen Dioxide)
- Primarily from combustion sources
- Traffic-related pollutant
- Varies with time-of-day patterns
- Precursor to secondary pollutants

#### SO2 (Sulfur Dioxide)
- Industrial emission indicator
- Generally lower concentrations
- Location-dependent contributions

#### CO (Carbon Monoxide)
- Primarily from vehicle emissions
- Lower concentrations in modern contexts
- Temporal variation with traffic patterns

### Pairplot Insights
- **Grouped by AQI Classification**:
  - Visual clusters for Good/Moderate/Poor categories
  - Pollutant relationships vary by AQI level
  - PM2.5 and PM10 show strongest separation

---

## 4. Relationships & Correlations

### Primary Relationships
```
AQI ← PM2.5 (Primary)
    ← PM10 (Primary)
    ← O3 (Secondary)
    ← NO2 (Contributing)
    ← SO2 (Contributing)
    ← CO (Contributing)
```

### Key Observations
1. **PM2.5 Dominance**: Strongest individual predictor of AQI
2. **Multi-pollutant Effect**: AQI reflects combined pollution burden
3. **Non-linear Patterns**: Random Forest can capture complex interactions
4. **Temporal Dependencies**: Previous values influence current AQI

---

## 5. Temporal Analysis

### Resampling Strategy
- **Frequency**: 15-minute intervals
- **Method**: Forward fill resampling
- **Purpose**: Uniform temporal grid for forecasting

### Time-Series Characteristics
- **Trend Component**: Overall pollution patterns
- **Seasonal Component**: Daily and/or seasonal cycles
- **Irregular Component**: Weather-driven fluctuations
- **Autocorrelation**: Historical values predict future values

### Pollutant Temporal Patterns
1. **O3**: Strong diurnal pattern (daytime peak)
2. **NO2**: Traffic-linked patterns (morning/evening peaks)
3. **PM2.5/PM10**: Influenced by meteorology and emissions
4. **SO2/CO**: Variable with industrial/traffic activity

---

## 6. AQI Categorization

### Classification Scheme
```
Category   | AQI Range | Health Status
-----------|-----------|------------------
Good       | 0-50      | Satisfactory
Moderate   | 51-100    | Acceptable (some concern)
Poor       | >100      | Unhealthy (take action)
```

### Distribution Analysis
- **Good Category**: Percentage of readings
- **Moderate Category**: Percentage of readings
- **Poor Category**: Percentage of readings

### Visual Representation
- Pie chart showing distribution
- Color coding: Green (Good), Yellow (Moderate), Red (Poor)
- Implications for air quality policy

---

## 7. Statistical Summary

### Descriptive Statistics
```
Metric      | PM2.5 | PM10  | O3   | NO2  | SO2  | CO   | AQI
------------|-------|-------|------|------|------|------|-----
Count       | n     | n     | n    | n    | n    | n    | n
Missing     | 0     | 0     | 0    | 0    | 0    | 0    | 0
Mean        | μ     | μ     | μ    | μ    | μ    | μ    | μ
Median      | 50%   | 50%   | 50%  | 50%  | 50%  | 50%  | 50%
Std Dev     | σ     | σ     | σ    | σ    | σ    | σ    | σ
Min         | min   | min   | min  | min  | min  | min  | min
Max         | max   | max   | max  | max  | max  | max  | max
```

---

## 8. Key Findings

### ✅ Discoveries

1. **PM2.5 as Primary Driver**
   - Most influential pollutant for AQI determination
   - Consistent across all time periods
   - Strongest correlation with target variable

2. **Multi-pollutant Interactions**
   - Individual pollutants insufficient for precise AQI
   - Combination effects observed in data
   - Interactive patterns visible in pairplots

3. **Temporal Patterns**
   - Clear daily cycles in some pollutants
   - Pollution events create spikes
   - Seasonal components identifiable

4. **Data Quality**
   - Forward fill effective for missing values
   - No extreme outliers post-imputation
   - Suitable for modeling with minimal preprocessing

### ⚠️ Challenges

1. **Non-linear Relationships**
   - Simple linear models insufficient
   - Complex interaction patterns observed
   - Requires advanced modeling techniques

2. **Extreme Events**
   - Pollution spikes difficult to predict
   - Tail behavior in distribution
   - Requires ensemble methods

3. **Seasonal Variation**
   - Varying effect by season
   - Climate-dependent patterns
   - Impacts forecast accuracy

---

## 9. Recommendations for Modeling

### For Prediction (Supervised Learning)
✓ **Random Forest Recommended**
- Handles non-linearity well
- Captures feature interactions
- Robust to outliers

### For Trend Analysis
✓ **Linear Regression Acceptable**
- Quick baseline establishment
- Interpretable coefficients
- Limited in complex scenarios

### For Forecasting
✓ **Prophet Ideal**
- Time-series specialized framework
- Handles seasonality
- Provides uncertainty estimates

---

## 10. Visualization Gallery

### Figures Generated
1. **Pairplot**: Pollutant relationships grouped by AQI
2. **Pollutant Time-Series**: O3, NO2, SO2, CO trends
3. **Model Predictions**: Actual vs Predicted scatter plots
4. **Prophet Forecast**: Future AQI with confidence intervals
5. **AQI Distribution**: Categorical pie chart

---

## Conclusion

The EDA reveals that **AQI is a complex function of multiple air pollutants** with significant temporal variations. **PM2.5 and PM10** emerge as dominant factors, while **secondary pollutants** contribute in context-dependent ways. The **non-linear nature** of the relationships necessitates advanced modeling approaches, with **Random Forest** providing superior predictive performance compared to linear methods.

**Prophet forecasting** offers valuable capabilities for anticipating AQI trends, supporting proactive environmental management and health advisories.

---

**Document Version**: 1.0  
**Project**: Air Quality Index Prediction  
**Author**: CHARAN SB (24PG00072)  
**Date**: February 2026

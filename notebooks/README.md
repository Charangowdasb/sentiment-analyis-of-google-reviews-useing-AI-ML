# Notebooks Directory

This directory contains Jupyter notebooks for the Air Quality Index (AQI) prediction project.

## Notebooks

### 📓 CHARAN24PG00072.ipynb
**Main EDA and Analysis Notebook**

#### Purpose
Comprehensive exploratory data analysis and machine learning modeling for AQI prediction.

#### Contents

1. **Project Overview & Setup**
   - Project description and objectives
   - Library imports (Pandas, Scikit-Learn, Prophet, Matplotlib, Seaborn)
   - Google Colab drive mounting

2. **Data Loading & Preprocessing**
   - Load air pollution dataset
   - Data shape and structure inspection
   - Missing value handling using forward fill
   - Data quality verification

3. **Exploratory Data Analysis**
   - Pairplot visualization of key pollutants
   - Feature relationships analysis
   - Pollutant distributions

4. **Machine Learning Models**
   - **Linear Regression**: Baseline model
     - Model training and evaluation
     - Actual vs Predicted visualization
     - Performance metrics
   
   - **Random Forest**: Advanced prediction
     - Model training with 100 estimators
     - Actual vs Predicted visualization
     - Performance comparison
     - Example prediction: `[25, 80, 18.8, 26.1, 11.5, 260, 32, 46]`

5. **Time-Series Forecasting**
   - Prophet model setup
   - Data resampling (15-minute intervals)
   - Future period forecasting (200 periods)
   - Confidence interval visualization
   - Training end marking

6. **Pollutant Temporal Analysis**
   - 4-panel subplot for O3, NO2, SO2, CO
   - Time-series trend visualization
   - Temporal pattern identification

7. **AQI Categorization**
   - Classification function (Good/Moderate/Poor)
   - Distribution analysis
   - Pie chart visualization with custom colors

8. **Key Insights**
   - PM2.5 and PM10 impact
   - Model performance comparison
   - Prophet forecasting value
   - Time-series pattern importance

#### Running the Notebook

```bash
# Install Jupyter if needed
pip install jupyter notebook

# Start Jupyter
jupyter notebook

# Open CHARAN24PG00072.ipynb in the browser
```

#### Data Requirements
- `data_air.csv`: Air pollution dataset with columns:
  - `location_id`
  - `datetimeUtc`
  - `pm2.5`, `pm10`
  - `o3`, `no2`, `so2`, `co`
  - `AQI`

#### Environment
- **Python Version**: 3.7+
- **Execution Environment**: Google Colab (with drive mounting) or local Jupyter
- **Dataset Location**: `/content/data_air.csv` (Colab) or local `data/data_air.csv`

#### Key Outputs

**Visualizations Generated**:
1. Pairplot of pollutants grouped by AQI category
2. Linear Regression: Actual vs Predicted scatter
3. Random Forest: Actual vs Predicted scatter
4. Prophet forecast with confidence intervals
5. Pioneer forecast with training end marker
6. 4-panel pollutant time-series
7. AQI category pie chart (Good/Moderate/Poor)

**Model Results**:
- Linear Regression R² score
- Random Forest R² score
- Random Forest example prediction

**Forecasts**:
- 200-period future predictions with bounds
- Last training date identification

#### Dependencies
See `requirements.txt` for complete list:
```
pandas>=1.3.0
numpy>=1.21.0
scikit-learn>=1.0.0
prophet>=1.1.0
matplotlib>=3.4.0
seaborn>=0.11.0
```

#### Time Estimate
- First run (with data load): 5-10 minutes
- Subsequent runs (cached): 2-3 minutes
- Model training: ~1 minute
- Prophet forecasting: ~2 minutes

#### Notes
- Forward fill method handles missing values (preserves temporal continuity)
- 80/20 train-test split for model validation
- Random state = 42 ensures reproducibility
- Prophet uses 15-minute interval resampling for uniform temporal grid

#### Extension Ideas
- Add cross-validation for model evaluation
- Implement hyperparameter tuning (GridSearchCV)
- Add additional models (XGBoost, LSTM)
- Integrate weather data
- Build real-time prediction API
- Create automated alert system

---

## Notebook Best Practices

### When Running
1. Clear all outputs before committing (`Kernel → Restart & Clear Output`)
2. Run cells in sequence from top to bottom
3. Handle data paths appropriately (local vs cloud)
4. Note execution time for large cells

### When Modifying
1. Keep cells focused on single tasks
2. Add markdown cells to explain complex sections
3. Include comments for non-obvious code
4. Update outputs after changes

### When Sharing
1. Include cell execution numbers (Jupyter auto-generates)
2. Document dependencies clearly
3. Provide sample output
4. Include instructions for data loading

---

## Related Documentation
- [Main README](../README.md) - Project overview
- [EDA_ANALYSIS.md](../docs/EDA_ANALYSIS.md) - Detailed analysis report
- [MODELS.md](../docs/MODELS.md) - Model documentation
- [INSIGHTS.md](../docs/INSIGHTS.md) - Key findings

---

## Questions?

Refer to:
- Notebook code comments
- Documentation in `/docs/`
- GitHub Issues for bug reports
- CONTRIBUTING.md for contribution guidelines

---

**Happy Analyzing! 📊**

*This notebook is designed to be both educational and production-ready. Explore, learn, and build upon it!*

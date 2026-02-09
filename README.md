# Air Quality Index (AQI) Prediction and Analysis

## Overview
This project focuses on **Air Quality Index (AQI) prediction and analysis** using real-world air pollution data. It combines exploratory data analysis, machine learning, and time-series forecasting to monitor and predict air quality trends.

## Project Objectives
- ✅ **Data Preprocessing**: Handle missing values and format temporal data
- ✅ **Exploratory Analysis**: Visualize pollutant distributions and relationships  
- ✅ **Predictive Modeling**: Build and compare ML models (Linear Regression, Random Forest)
- ✅ **Time-Series Forecasting**: Use Prophet for future AQI trend prediction
- ✅ **AQI Categorization**: Classify air quality as Good, Moderate, or Poor

## Key Features

### Data Analysis
- Comprehensive preprocessing with forward-fill for missing values
- Pairplot analysis of key pollutants (PM2.5, PM10, O3, NO2, SO2, CO)
- Time-series visualizations of pollutant trends
- Statistical summaries and distributions

### Machine Learning Models
| Model | Purpose | Performance |
|-------|---------|-------------|
| **Linear Regression** | Baseline trend analysis | Good for linear relationships |
| **Random Forest** | Advanced AQI prediction | Superior for complex patterns |
| **Prophet** | Time-series forecasting | Excellent for trend prediction |

### Visualizations
- **Pairplots**: Pollutant correlations grouped by AQI
- **Actual vs Predicted**: Model performance comparison
- **Time-Series Plots**: Historical and forecasted AQI with confidence intervals
- **Pollutant Trends**: Individual pollutant behavior over time
- **AQI Categories**: Distribution pie chart (Good/Moderate/Poor)

## Project Structure
```
air-quality-aqi-prediction/
├── README.md                              # This file
├── data/
│   └── data_air.csv                       # Air pollution dataset
├── notebooks/
│   ├── CHARAN24PG00072.ipynb              # Main EDA and analysis notebook
│   └── README.md                          # Notebook guide
├── docs/
│   ├── EDA_ANALYSIS.md                    # Detailed EDA documentation
│   ├── MODELS.md                          # Model descriptions and results
│   └── INSIGHTS.md                        # Key findings and recommendations
├── reports/
│   ├── EDA_report.pdf                     # Comprehensive report
│   └── CHARAN24PG00072_PPT.pptx           # Presentation slides
├── src/
│   ├── preprocessing.py                   # Data preprocessing utilities
│   ├── models.py                          # ML model implementations
│   └── forecasting.py                     # Prophet forecasting functions
└── requirements.txt                       # Python dependencies
```

## Dataset
- **Source**: Real-world air pollution data
- **File**: `data/data_air.csv`
- **Features**: 
  - PM2.5, PM10 (Particulate Matter)
  - O3 (Ozone)
  - NO2 (Nitrogen Dioxide)
  - SO2 (Sulfur Dioxide)
  - CO (Carbon Monoxide)
  - AQI (Air Quality Index)
  - Timestamps (datetimeUtc)
  - Location ID

## Key Insights

### Pollutant Impact
🔴 **PM2.5 and PM10** have the most significant impact on AQI levels
- Controlling these particulates is critical for air quality improvement

### Model Performance
🏆 **Random Forest** emerges as the best-performing model
- Handles complex, non-linear relationships better than Linear Regression
- Excellent for capturing pollution spikes

📊 **Linear Regression** 
- Suitable for basic trend analysis
- Limited effectiveness during extreme pollution events

### Forecasting
⏰ **Prophet Model** provides valuable insights:
- Early warning system for pollution events
- Enables proactive environmental planning
- Confidence intervals help assess prediction reliability

### Time-Series Patterns
- 📈 Time-based visualizations identify pollution sources
- 🕐 Temporal patterns aid regulatory action timing

## AQI Categories
| Category | AQI Range | Health Impact |
|----------|-----------|--------------|
| **Good** | 0-50 | Air quality is satisfactory |
| **Moderate** | 51-100 | Acceptable; may be a concern for some groups |
| **Poor** | >100 | Health advisories recommended |

## Technologies Used
- **Python 3.x**
- **Pandas**: Data manipulation and analysis
- **NumPy**: Numerical computations
- **Scikit-Learn**: Machine learning models
- **Prophet**: Time-series forecasting
- **Matplotlib & Seaborn**: Data visualization

## Installation

### Prerequisites
- Python 3.7+
- pip or conda

### Setup
```bash
# Clone the repository
git clone https://github.com/Charangowdasb/Air-Quality-Index-AQI-prediction-and-analysis-using-real-world-air-pollution-data.git

# Navigate to project directory
cd Air-Quality-Index-AQI-prediction-and-analysis-using-real-world-air-pollution-data

# Install dependencies
pip install -r requirements.txt
```

## Usage

### Running the Notebook
```bash
jupyter notebook notebooks/CHARAN24PG00072.ipynb
```

### Key Analysis Steps
1. **Data Loading & Preprocessing**: Handle missing values and format timestamps
2. **Exploratory Analysis**: Generate pairplots and trend visualizations
3. **Train-Test Split**: Prepare data for model training (80/20 split)
4. **Model Training**: Fit Linear Regression and Random Forest models
5. **Predictions**: Generate AQI predictions on test data
6. **Time-Series Forecasting**: Use Prophet for future predictions
7. **Categorization**: Classify AQI into Good/Moderate/Poor
8. **Visualization**: Create comprehensive plots for all analyses

## Results Summary

- **Training Data Size**: 80% of dataset
- **Test Data Size**: 20% of dataset
- **Resampling Frequency**: 15-minute intervals
- **Forecast Period**: 200 future periods (15-minute intervals)
- **Model Comparison**: Random Forest > Linear Regression for AQI prediction

## Documentation

Comprehensive documentation available in `/docs/`:
- **[EDA_ANALYSIS.md](docs/EDA_ANALYSIS.md)** - Detailed exploratory data analysis
- **[MODELS.md](docs/MODELS.md)** - Machine learning models and results
- **[INSIGHTS.md](docs/INSIGHTS.md)** - Key findings and recommendations

## Contributing
Contributions are welcome! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

## Author
**CHARAN SB** (24PG00072)
- Individual Project Contribution
- Air Quality Analysis & Prediction

## License
This project is available for educational and research purposes.

## Acknowledgments
- Real-world air pollution dataset
- Scikit-Learn and Prophet communities
- Research contributions from environmental data science

## Contact & Support
For questions or suggestions, please open an issue in the repository.

---

**Last Updated**: February 2026
**Status**: Active & Maintained
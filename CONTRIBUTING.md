# Contributing Guidelines

Thank you for your interest in contributing to the Air Quality Index prediction project!

## How to Contribute

### 1. Report Issues
- **Found a bug?** Open an issue with:
  - Clear description of the problem
  - Steps to reproduce
  - Expected vs actual behavior
  - Python version and environment details

- **Have suggestions?** Create an issue labeled "enhancement"

### 2. Submit Code Changes

#### Pull Request Process
1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AQI-improvement`)
3. Make your changes
4. Test thoroughly
5. Commit with clear messages (`git commit -m "Add PM2.5 forecasting"`)
6. Push to your fork
7. Submit a Pull Request with description

#### Code Standards
- Follow PEP 8 style guidelines
- Add docstrings to functions
- Include comments for complex logic
- Test code before submitting

#### Example PR Description
```markdown
## Description
Added LSTM model for sequential AQI prediction

## Changes
- Implemented LSTM architecture
- Added time-lag feature engineering
- Improved forecast accuracy by 15%

## Testing
- Tested with 6-month dataset
- Validates against Prophet baseline
- Cross-validation score: 0.87

## Related Issue
Closes #15
```

### 3. Improve Documentation
- Fix typos and clarity issues
- Add usage examples
- Document new features
- Update README with changes

### 4. Enhance Analysis
- Add new visualizations
- Develop additional models
- Improve feature engineering
- Optimize existing code

## Project Structure
```
air-quality-prediction/
├── notebooks/             # Jupyter notebooks for analysis
├── src/                   # Production-ready code
├── data/                  # Dataset files
├── docs/                  # Documentation
├── reports/               # Project reports
└── tests/                 # Test suite (to be added)
```

## Development Setup

### Prerequisites
- Python 3.7+
- Git

### Installation
```bash
# Clone the repository
git clone <your-fork-url>
cd Air-Quality-Index-AQI-prediction-and-analysis-using-real-world-air-pollution-data

# Create virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Install development dependencies (optional)
pip install jupyter notebook scipy statsmodels
```

## Testing

### Running Tests
```bash
# Run all tests
pytest tests/

# Run specific test file
pytest tests/test_models.py

# Run with coverage
pytest --cov=src tests/
```

### Adding Tests
Create test files in `tests/` directory:
```python
# tests/test_models.py
import unittest
from src.models import RandomForestAQI

class TestRandomForestModel(unittest.TestCase):
    def test_prediction_shape(self):
        # Test implementation
        pass
```

## Coding Guidelines

### Python Code
```python
# Good: Clear, documented, PEP 8 compliant
def predict_aqi(pollutants: dict) -> float:
    """
    Predict Air Quality Index from pollutant concentrations.
    
    Args:
        pollutants: Dict with keys 'pm25', 'pm10', 'o3', 'no2', 'so2', 'co'
    
    Returns:
        float: Predicted AQI value
    """
    # Implementation
    pass

# Avoid: Unclear, undocumented
def pred(p):
    return model.predict(p)
```

### Comments
```python
# Good: Explains WHY, not WHAT
# Use forward fill because temporal values have continuity
df.fillna(method='ffill', inplace=True)

# Avoid: Obvious comments
# Fill missing values
df.fillna(method='ffill', inplace=True)
```

## Commit Messages

### Format
```
[TYPE] Brief description (50 chars max)

Detailed explanation (if needed)
- Point 1
- Point 2

Fixes #123
```

### Types
- `[FEAT]` - New feature
- `[FIX]` - Bug fix
- `[DOCS]` - Documentation
- `[STYLE]` - Code style
- `[REFACTOR]` - Refactoring
- `[TEST]` - Tests
- `[PERF]` - Performance

### Examples
```
[FEAT] Add LSTM forecasting model for AQI prediction

Implemented LSTM network for sequential AQI prediction with attention mechanism.
Improves 7-day forecast accuracy by 18% compared to Prophet.

- Implemented bidirectional LSTM
- Added attention layer
- Included hyperparameter tuning
- Added unit tests

Fixes #42
```

## Review Process

### What We Look For
✅ **Will be approved if:**
- Code is clear and well-documented
- Follows project style guidelines
- Includes tests
- Improves project functionality
- Has proper commit messages

❌ **Will request changes if:**
- Code is hard to understand
- No tests provided
- Breaking changes without discussion
- Large unrelated changes mixed together

## Areas for Contribution

### High Priority
- [ ] Unit test suite (`tests/` directory)
- [ ] Hyperparameter optimization
- [ ] Additional forecasting models
- [ ] Real-time data integration

### Medium Priority
- [ ] Web dashboard for predictions
- [ ] API endpoint development
- [ ] Database integration
- [ ] Docker containerization

### Nice to Have
- [ ] Additional visualizations
- [ ] Performance optimizations
- [ ] Cloud deployment guides
- [ ] International adaptations

## Communication

### Questions or Discussion?
- Open an issue for discussion
- Use descriptive titles
- Provide context and examples
- Be respectful and constructive

### Code Review Etiquette
- Provide constructive feedback
- Ask questions kindly
- Acknowledge good work
- Follow the golden rule

## License

By contributing, you agree that your contributions will be licensed under the same license as the project.

---

## Recognition

Contributors will be:
- Listed in README.md
- Mentioned in release notes
- Added to CONTRIBUTORS.md
- Given credit for improvements

---

**Thank you for making this project better!** 

For major changes or feature requests, please open an issue first to discuss proposed changes.

**Questions?** Feel free to reach out or open a discussion issue!

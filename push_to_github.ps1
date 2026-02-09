# Push project to GitHub
Set-Location "D:\all project"

Write-Host "Current location: $(Get-Location)" -ForegroundColor Cyan
Write-Host "Checking git status..." -ForegroundColor Yellow

git status
Write-Host "`n" -ForegroundColor Gray

Write-Host "Adding all files..." -ForegroundColor Yellow
git add .

Write-Host "Creating commit..." -ForegroundColor Yellow
git commit -m "feat: Add comprehensive EDA documentation and organized project structure

- Added complete README.md with project overview
- Created docs/ with detailed EDA_ANALYSIS.md
- Added MODELS.md with ML model documentation
- Added INSIGHTS.md with key findings and recommendations
- Created CONTRIBUTING.md for collaboration guidelines
- Added requirements.txt with all Python dependencies
- Configured .gitignore for Python projects
- Organized project structure (notebooks, data, src, reports)
- Added documentation navigation guides"

Write-Host "`nPushing to GitHub..." -ForegroundColor Yellow
git push -u origin main

Write-Host "`nPush complete!" -ForegroundColor Green
Write-Host "Repository: https://github.com/Charangowdasb/Air-Quality-Index-AQI-prediction-and-analysis-using-real-world-air-pollution-data" -ForegroundColor Cyan

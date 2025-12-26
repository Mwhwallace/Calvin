# 🎲 CalvinBall League Analytics

> *"The only permanent rule is that you can't play it the same way twice!"* - Calvin

Welcome to the CalvinBall League Analytics project! This demonstration showcases Posit's powerful analytical tools through the lens of everyone's favorite imaginary sport from Bill Watterson's *Calvin and Hobbes* comic strip.

## ⚠️ Important Disclaimer

**This project contains SYNTHETIC DATA generated entirely by AI for demonstration purposes.**

All data, analysis, and insights in this project are completely artificial and created to showcase Posit's analytical capabilities. This is a playful homage to *Calvin and Hobbes* and has no official association with Bill Watterson or the comic strip.

The CalvinBall League, its players, teams, and statistics are entirely fictional and AI-generated. No real sports data or real people are represented in this project.

## 📊 What is CalvinBall?

CalvinBall is a fictional sport from *Calvin and Hobbes* where the rules are constantly changing and made up on the spot. The only permanent rule is that you can't play it the same way twice! This makes it the perfect dataset for demonstrating:

- Handling chaotic, unpredictable data
- Creating compelling visualizations from messy datasets
- Building interactive dashboards for data exploration
- Maintaining analytical rigor even when the data is absurd

## 🎯 Project Components

This demo includes:

1. **Synthetic Data Generation**: Programmatically generated CalvinBall league data with delightfully chaotic characteristics
2. **Exploratory Data Analysis**: A comprehensive Quarto report analyzing three seasons of CalvinBall madness
3. **Interactive Dashboard**: A Shiny application for exploring teams, players, and the chaos in real-time

## 🚀 Getting Started

### Prerequisites

- R version 4.5.0 or higher
- RStudio (recommended) or any R-capable IDE

### Installation

1. Clone or download this project

2. Open the RStudio project file:
   ```r
   # Open calvinball-demo.Rproj in RStudio
   ```

3. Restore the R environment (this will install all required packages):
   ```r
   renv::restore()
   ```

### Generating Data

Generate the CalvinBall League dataset:

```r
source("generate_data.R")
```

This creates several CSV files in the `data/` directory:
- `players.csv` - Player roster with team assignments
- `teams.csv` - Team information
- `games.csv` - Game results across 3 seasons
- `player_stats.csv` - Individual player game statistics
- `season_summary.csv` - Season-level summary statistics

### Running the Analysis

#### Quarto Report

To render the exploratory data analysis report:

```r
quarto::quarto_render("calvinball_analysis.qmd")
```

Or use Quarto CLI:

```bash
quarto render calvinball_analysis.qmd
```

The rendered HTML report will open automatically, featuring:
- Score distribution analysis (including negative scores!)
- Team performance comparisons
- Player leaderboards across absurd metrics
- Temporal trends across seasons
- The mysterious "Song Quality" analysis

#### Interactive Shiny App

Launch the interactive dashboard:

```r
shiny::runApp("app")
```

The dashboard includes:
- **Overview Tab**: High-level statistics and score distributions
- **Teams Tab**: Team-specific performance analysis
- **Players Tab**: Individual player statistics and leaderboards
- **Chaos Analytics**: Deep dives into CalvinBall's most bizarre metrics

## 🎪 Key Features Demonstrated

### Data Science Capabilities
- **Data Generation**: Reproducible synthetic data creation
- **Data Wrangling**: Complex aggregations and transformations
- **Visualization**: Custom ggplot2 themes and plotly interactivity
- **Statistical Analysis**: Exploring patterns in chaotic data

### Posit Product Integration
- **Posit Workbench**: Development environment for R and Python
- **Posit Connect**: Deployment platform for reports and applications
- **Quarto**: Next-generation publishing system
- **Shiny**: Interactive web applications with R

## 📚 Project Structure

```
calvinball-demo/
├── calvinball-demo.Rproj    # RStudio project file
├── _brand.yml                # Brand styling for reports
├── generate_data.R           # Data generation script
├── calvinball_analysis.qmd   # Quarto analysis report
├── renv.lock                 # R package dependencies
├── README.md                 # This file
├── posit-README.md           # Internal guide for Posit employees
├── data/                     # Generated data files
│   ├── players.csv
│   ├── teams.csv
│   ├── games.csv
│   ├── player_stats.csv
│   └── season_summary.csv
└── app/                      # Shiny application
    └── app.R
```

## 🎨 The CalvinBall Metrics

This project tracks eight wonderfully absurd CalvinBall metrics:

| Metric | Description |
|--------|-------------|
| **Wickets Scored** | Because why not cricket terminology? |
| **Opposite Touchdowns** | Can be negative! |
| **Time Reversal Bonus** | For when you declare a time-reversal zone |
| **Mask Points** | Masks are mandatory equipment |
| **Flag Captures** | The CalvinBall flag is sacred |
| **Invisible Zones Crossed** | Only the truly skilled can navigate these |
| **Spontaneous Rule Declarations** | The heart of CalvinBall strategy |
| **Song Quality Score** | Victory songs are judged harshly |
| **Style Points** | Because *flair matters* |

## 💡 Extending This Project

This demo can serve as inspiration for your own analytical projects:

1. **Adapt the Data Structure**: Modify `generate_data.R` to create data relevant to your industry
2. **Customize the Analysis**: Use the Quarto report template for your own exploratory analysis
3. **Build Your Dashboard**: The Shiny app provides a framework for interactive data exploration
4. **Apply the Branding**: Edit `_brand.yml` to match your organization's visual identity

## 🤝 About Posit

Posit (formerly RStudio) provides professional tools for data science teams:

- **Posit Workbench**: IDE for R and Python with enterprise security
- **Posit Connect**: Deployment platform for reports, apps, and APIs
- **Posit Package Manager**: Centralized package management

Learn more at [posit.co](https://posit.co)

## 📄 License

This project is provided as-is for demonstration purposes. Feel free to use it as a template for your own projects!

## 🙏 Acknowledgments

- **Bill Watterson** for creating *Calvin and Hobbes* and inspiring generations with his creativity
- **James Blair** for the [{calvinball}](https://github.com/blairj09/calvinball) R package
- The **Posit team** for their amazing data science tools

---

## Technical Notes

### Built With
- R 4.5.2
- Quarto for reproducible reporting
- Shiny for interactive dashboards
- {calvinball}, {dplyr}, {ggplot2}, {bslib}, and many more amazing R packages

### Environment Management
This project uses `{renv}` for reproducible package management. All dependencies are tracked in `renv.lock`.

---

*"The score is Q to 12!"*

**Remember**: This is a demonstration project with completely synthetic, AI-generated data. All CalvinBall League data is fictional and created for educational purposes.

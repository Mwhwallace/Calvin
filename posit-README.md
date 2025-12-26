# CalvinBall League Analytics - Internal Demo Guide

**For Posit Employees Only**

## 🎯 Demo Overview

This is a fun, lighthearted demonstration project that showcases Posit's analytical capabilities through the lens of CalvinBall - the fictional sport from Bill Watterson's *Calvin and Hobbes* where the only rule is "you can't play it the same way twice!"

**Target Audience**: Any customer or prospect, particularly those who:
- Need to handle messy, chaotic, or unconventional data
- Want to see Posit's full stack in action (data generation → analysis → deployment)
- Appreciate creativity and humor in technical demonstrations
- Work in sports analytics, entertainment, or any field with unpredictable data

**Demo Duration**: 10-15 minutes for overview, up to 30 minutes for deep dive

## 📊 What's Included

1. **Data Generation** (`generate_data.R`)
   - Uses the [{calvinball}](https://github.com/blairj09/calvinball) package
   - Generates 3 seasons of completely absurd sports data
   - Includes negative scores, extreme outliers, and 8 different scoring systems

2. **Exploratory Analysis** (`calvinball_analysis.qmd`)
   - Comprehensive Quarto report
   - Explores chaos with statistical rigor
   - Entertaining narrative with actual insights

3. **Interactive Dashboard** (`app/app.R`)
   - Shiny application with modern bslib design
   - Four main sections: Overview, Teams, Players, Chaos Analytics
   - Real-time data exploration and filtering

## 🎪 The CalvinBall Dataset Explained

### What Makes This Data Special

CalvinBall is intentionally chaotic, which makes it perfect for demonstrating how Posit handles real-world messy data:

- **Negative Scores**: ~15% of games have negative scores (when someone declares a "reverse-points zone")
- **Extreme Outliers**: ~10% of games have scores in the thousands
- **Multiple Scoring Systems**: 8 different systems used randomly
- **Ties Are Possible**: Unlike most sports, ties can happen
- **Absurd Metrics**: Wickets, opposite touchdowns, time reversal bonuses, song quality scores, etc.

### The Fictional League Structure

- **6 Teams** with Calvin and Hobbes-inspired names (Transmogrifiers, Time Travelers, etc.)
- **36 Players** with whimsical names (Captain Spiff, Professor Quantum, etc.)
- **225 Games** across 3 seasons (75 games per season)
- **1,350 Player Statistics** individual game performances

## 🎬 Demo Script

### Opening (2 minutes)

**Hook**: "Have you ever heard of CalvinBall? It's a fictional sport from Calvin and Hobbes where the only rule is you can't play it the same way twice. Today I'm going to show you how Posit handles data that's this chaotic and unpredictable."

**Context**:
- Explain CalvinBall briefly (show a comic strip if available)
- Emphasize that all data is synthetic and AI-generated
- Note that while this is playful, the techniques apply to any messy real-world data

### Part 1: Data Generation (3 minutes)

**Show**: `generate_data.R`

**Key Points**:
- Built on the {calvinball} R package
- Reproducible with seed (set.seed(42))
- Generates realistic-but-absurd data programmatically
- Creates multiple related datasets (players, teams, games, stats)

**Run**:
```r
source("generate_data.R")
```

**Talk Track**: "In 30 seconds, we've generated a complete three-season sports league with all the complexity and chaos of CalvinBall. Notice the data includes negative scores, extreme outliers, and multiple scoring systems. This is similar to what you might face with sensor data, social media metrics, or any real-world system where the rules change frequently."

### Part 2: Exploratory Analysis (5-7 minutes)

**Show**: Rendered Quarto report (`calvinball_analysis.html`)

**Key Sections to Highlight**:

1. **Score Distribution** (30 sec)
   - "Look at this distribution - scores from -150 to over 2000"
   - "Most analytics tools would choke on this, but Posit handles it elegantly"

2. **Team Performance** (1 min)
   - "Despite the chaos, we can still identify team strengths"
   - Show the offense vs defense scatter plot
   - "Notice how even with randomness, patterns emerge"

3. **Player Analysis** (1-2 min)
   - Style points leaders table
   - Opposite touchdown chart
   - "We can rank players even when the metrics are absurd"

4. **Temporal Trends** (1 min)
   - Seasonal summary table
   - Violin plots by season
   - "Is the chaos consistent? Yes! That's actually a finding."

5. **Song Quality Analysis** (1-2 min)
   - "This is my favorite - victory songs are apparently judged harshly in CalvinBall"
   - Show potential correlation with win percentage
   - "Even silly metrics can reveal insights"

**Talk Track**: "This report was created entirely in Quarto, which means it's reproducible, version-controlled, and can be automatically regenerated with new data. Every plot, table, and insight you see here came from code, not manual Excel work."

### Part 3: Interactive Dashboard (3-5 minutes)

**Show**: Shiny app (launch with `shiny::runApp("app")`)

**Demo Flow**:

1. **Overview Tab** (30 sec)
   - Show value boxes (games, players)
   - Interactive score distribution plot

2. **Teams Tab** (1-2 min)
   - Select a team from dropdown
   - Show score history over time
   - Highlight scoring system performance
   - "Notice how the interface updates instantly"

3. **Players Tab** (1 min)
   - Show sortable/searchable player table
   - Highlight style points visualization
   - "Users can explore the data themselves without writing code"

4. **Chaos Analytics Tab** (1 min)
   - Show the value boxes (negative games, extreme scores, ties)
   - The Trinity plot (wickets-mask-flags)
   - "Even searching for patterns in chaos becomes fun"

**Talk Track**: "This Shiny dashboard was built with bslib, giving us a modern, responsive interface without writing any CSS or JavaScript. Users can explore the data, filter by team, and discover their own insights."

### Closing (1-2 minutes)

**Summary**:
- "We took completely chaotic, absurd data and made it analyzable, visualizable, and interactive"
- "Everything you saw is reproducible, deployable, and scalable"
- "The same workflow applies to your real-world messy data"

**Posit Value Props**:
1. **Posit Workbench**: "All development happens in a secure, enterprise IDE"
2. **Posit Connect**: "Deploy the report and dashboard so anyone can access them"
3. **Reproducibility**: "Using renv and Quarto, this entire project is reproducible on any system"

**Transition to Customer Discussion**:
- "What kind of chaotic or unconventional data do you work with?"
- "Where do you currently struggle with data exploration and communication?"
- "Would your team benefit from interactive dashboards like this?"

## 🔧 Setup Instructions

### Pre-Demo Checklist

- [ ] Open RStudio project (`calvinball-demo.Rproj`)
- [ ] Run `renv::restore()` to install packages (do this before the demo!)
- [ ] Run `source("generate_data.R")` to generate fresh data
- [ ] Pre-render the Quarto report for faster display
- [ ] Test launch the Shiny app to ensure it works
- [ ] Have the GitHub repo open: https://github.com/blairj09/calvinball

### During Demo Setup (5 minutes before)

1. Open RStudio with project loaded
2. Open these files in tabs:
   - `generate_data.R`
   - `calvinball_analysis.qmd`
   - Rendered HTML report
   - `app/app.R`
3. Have R console ready for running commands
4. Test that Shiny app launches correctly

### System Requirements

- R 4.5.0 or higher
- All packages installed via renv
- Internet connection (for initial package installation only)

## 🎓 Technical Deep Dive Notes

For technical audiences or follow-up questions:

### Data Generation
- Uses `{calvinball}` package by James Blair
- Employs various probability distributions:
  - Exponential for normal scores
  - Normal for extreme scores
  - Uniform for song quality
  - Poisson for count data (wickets, flags)
- Reproducible with seed

### Analysis Techniques
- dplyr for data wrangling (group_by, summarise, joins)
- ggplot2 for visualization with custom themes
- tidyr for reshaping data (pivot_longer)
- Statistical techniques: correlation, aggregation, distribution analysis

### Dashboard Architecture
- Shiny with bslib for modern UI
- Reactive programming for instant updates
- plotly for interactive plots
- DT for searchable/sortable tables
- Modular structure separating UI and server logic

### Deployment Options
On **Posit Connect**:
- Static report: Deploy Quarto HTML directly
- Interactive app: One-click deployment from RStudio
- Scheduled updates: Auto-regenerate with new data
- Access controls: Manage who sees what

## 🐛 Troubleshooting

### Common Issues

**Issue**: Packages won't install
- **Fix**: Run `renv::restore()` from the R console
- **Fix**: Check internet connection
- **Fix**: Try `renv::repair()` if needed

**Issue**: Data files missing
- **Fix**: Run `source("generate_data.R")`
- **Check**: Look for files in `data/` directory

**Issue**: Shiny app won't launch
- **Fix**: Run from project root, not from `app/` directory
- **Command**: `shiny::runApp("app")`
- **Check**: Ensure all packages are loaded

**Issue**: Quarto won't render
- **Check**: Quarto is installed system-wide
- **Alternative**: Use `quarto::quarto_render()` in R
- **Alternative**: Use RStudio's Render button

**Issue**: Plots look different
- **Cause**: Random data generation without seed
- **Fix**: Data is regenerated each time; slight variations are normal
- **Note**: Set seed in `generate_data.R` for exact reproducibility

## 📝 Key Messages for Different Audiences

### Sports Analytics Teams
- "Handling unconventional scoring systems and metrics"
- "Real-time dashboard for game-day analysis"
- "Reproducible reports for season summaries"

### Data Science Teams
- "Managing messy, unpredictable data"
- "End-to-end workflow from generation to deployment"
- "Collaborative development with version control"

### Business Intelligence Teams
- "Interactive dashboards without IT involvement"
- "Self-service analytics for non-technical users"
- "Scheduled automated reporting"

### Executives/Management
- "Faster insights from complex data"
- "Professional, branded reports and dashboards"
- "Reduced time from analysis to decision"

## 🎨 Customization Ideas

Want to adapt this for a specific customer?

1. **Modify Team Names**: Edit `generate_data.R` to use industry-relevant terms
2. **Change Metrics**: Adapt the scoring types to match customer's domain
3. **Adjust Branding**: Update `_brand.yml` with customer's colors
4. **Add Features**: Extend the dashboard with customer-specific views
5. **Scale Data**: Increase n_players, n_games for "enterprise scale" demo

## 📚 Additional Resources

- CalvinBall Package: https://github.com/blairj09/calvinball
- Quarto Documentation: https://quarto.org
- Shiny Documentation: https://shiny.posit.co
- bslib Documentation: https://rstudio.github.io/bslib

## ✅ Pre-Demo Test Checklist

Run through this checklist at least 30 minutes before your demo:

- [ ] Project opens without errors
- [ ] `renv::restore()` completes successfully
- [ ] Data generation script runs without errors
- [ ] All data files created in `data/` directory
- [ ] Quarto report renders completely (or pre-rendered version is available)
- [ ] Shiny app launches successfully
- [ ] All visualizations display correctly
- [ ] Interactive features work (team selector, filters, etc.)
- [ ] No console errors or warnings
- [ ] Internet connection is stable (if demoing)

## 🎯 Success Metrics

You'll know the demo was successful if:

1. **Engagement**: Customer laughs or smiles during the demo (CalvinBall is inherently fun!)
2. **Questions**: Customer asks "Could we do this with our data?"
3. **Recognition**: Customer identifies parallels to their own messy data challenges
4. **Interest**: Customer wants to see their data in a similar format
5. **Follow-up**: Customer asks about Posit licensing, Connect deployment, or POC

## 💡 Pro Tips

1. **Lead with Humor**: CalvinBall is silly - embrace it! This makes the demo memorable.
2. **Bridge to Reality**: Always connect back to real-world data challenges
3. **Show, Don't Tell**: Let them see the code run, don't just describe it
4. **Invite Participation**: "Which team should we look at?" "What metric interests you?"
5. **Handle Randomness**: Data generation includes randomness - this is a feature, not a bug
6. **Have Fun**: If you're having fun, they'll have fun

## 🔗 Next Steps After Demo

1. **Offer POC**: "We could create something similar with your data"
2. **Schedule Deep Dive**: "Let's explore Posit Connect for deployment"
3. **Share Resources**: "I'll send you the GitHub repo for this demo"
4. **Discuss Pain Points**: "What are your current analytics bottlenecks?"
5. **Set Up Trial**: "Would you like to try Posit Workbench?"

---

## Final Notes

This demo is intentionally playful and fun because:
- It's memorable and stands out from typical software demos
- It demonstrates technical capabilities without customer data
- It breaks the ice and makes the conversation more relaxed
- It shows that data work doesn't have to be boring

**Remember**: "The score is Q to 12!" is the perfect way to end the demo. It's nonsensical, it's CalvinBall, and it brings a smile.

Good luck with your demo! 🎲

---

*Questions? Reach out to the Posit Solutions Engineering team.*

# IPL Performance Analytics: Team, Player and Match Insights

An end-to-end IPL data analytics project that uses **Python, MySQL 8, SQL, and Power BI** to analyze team performance, player statistics, toss impact, scoring patterns, bowling performance, and season-wise trends.

## Project Overview

The Indian Premier League (IPL) generates a large amount of match and ball-by-ball data. This project analyzes IPL matches and deliveries to identify useful patterns related to:

- Team performance
- Player batting performance
- Player bowling performance
- Toss decisions and match outcomes
- Match-phase scoring
- Season-wise scoring trends
- Venue performance
- Player of the Match awards

The project combines **data cleaning, relational database analysis, SQL queries, exploratory data analysis (EDA), and Power BI visualization**.

## Objectives

The main objectives of this project are:

1. Analyze team-wise match wins and win percentages.
2. Identify the top run scorers and wicket takers.
3. Analyze batting strike rates and boundary contribution.
4. Analyze bowling economy and bowling strike rate.
5. Study the impact of winning the toss.
6. Compare batting first and chasing performance.
7. Analyze scoring rates across IPL seasons.
8. Compare scoring patterns across Powerplay, Middle and Death phases.
9. Identify batting-friendly venues.
10. Analyze Player of the Match awards.
11. Build an interactive Power BI dashboard for visual analysis.

## Technology Stack

| Technology | Purpose |
|---|---|
| Python | Data cleaning and preprocessing |
| Pandas | Data manipulation |
| MySQL 8 | Relational database and SQL analysis |
| SQL | Data analysis and querying |
| Matplotlib | Exploratory data visualization |
| Power BI | Interactive dashboard |
| GitHub | Version control and project repository |

## Dataset

The project uses IPL match-level and ball-by-ball delivery data.

### Dataset Size

- Matches: 1,095
- Deliveries: 260,920

### Main Tables

#### `matches`

Contains match-level information such as:

- Match ID
- Season
- Teams
- Venue
- Toss winner
- Toss decision
- Match winner
- Player of the Match

#### `deliveries`

Contains ball-by-ball information such as:

- Match ID
- Batting team
- Bowling team
- Batter
- Bowler
- Runs scored
- Extra runs
- Extra type
- Wicket information
- Match phase
- Legal-ball indicator
- Bowler-wicket indicator

## Database

The main database used in this project is:

**MySQL 8**

Database name:

```sql
ipl_analytics
```

Main tables:

```text
ipl_analytics
├── matches
└── deliveries
```

A derived view is also created:

```text
team_results
```

### Database Workflow

```text
Raw IPL Data
      ↓
Python / Pandas
      ↓
Data Cleaning & Preprocessing
      ↓
MySQL 8
      ↓
SQL Analysis
      ↓
EDA & Visualization
      ↓
Power BI Dashboard
```

## Data Cleaning and Preprocessing

The dataset was cleaned and prepared before analysis.

The preprocessing includes:

- Standardizing team names
- Cleaning season and venue information
- Creating match-phase categories
- Identifying legal deliveries
- Identifying bowler wickets
- Handling extra runs
- Creating derived analytical fields
- Performing basic data validation

Additional fields used for analysis include:

- `is_legal_ball`
- `is_bowler_wicket`
- `is_ball_faced`
- `runs_conceded`
- `phase`

## SQL Analysis

The project contains SQL queries for different analytical categories.

### Batting Analysis

The SQL analysis includes:

1. Top run scorers
2. Strike rate with minimum balls faced
3. Most sixes
4. Boundary percentage
5. Strike rate by match phase

### Bowling Analysis

6. Top wicket takers  
7. Economy rate  
8. Best death-over bowlers  
9. Bowling strike rate  
10. Dismissal type breakdown

### Team Analysis

11. Team win percentage  
12. Toss winner vs match winner  
13. Bat first vs chase analysis  
14. Highest team innings totals

### Season and Venue Analysis

15. Season-wise scoring rate  
16. Runs per over by phase and season  
17. Venue scoring rate  
18. Player of the Match awards

The complete SQL analysis is available in:

```text
sql/
└── IPL_Custom_Analysis.sql
```

## Exploratory Data Analysis

EDA was performed using Python to understand important patterns in the dataset.

The analysis includes:

- Team-wise wins
- Season-wise total runs
- Top batsmen
- Top bowlers
- Toss impact
- Player of the Match awards
- Runs by match phase

EDA visualizations are available in:

```text
images/
```

## Power BI Dashboard

An interactive Power BI dashboard was developed to visualize IPL performance and match insights.

The dashboard focuses on:

- Team performance
- Player performance
- Toss impact
- Scoring trends
- Dismissal patterns
- Match-phase analysis

Power BI file:

```text
ipl.pbix
```

### Key Dashboard Insights

- Winning the toss and choosing to field was associated with a higher match-win percentage for the toss-winning team.
- Death overs show the highest scoring rate compared with earlier match phases.
- Caught dismissals represent the largest dismissal category.
- Scoring rate generally increases during the Death phase.

## Key Findings

### Team Performance

Mumbai Indians have the highest number of wins in the analyzed dataset, followed by Chennai Super Kings and Kolkata Knight Riders.

### Toss Impact

The analysis shows that teams choosing to field after winning the toss had a higher toss-winner match-win rate than teams choosing to bat first.

This indicates an association in the dataset, not a guarantee that winning the toss leads to winning the match.

### Season Scoring

The total number of runs varies across IPL seasons, with later seasons showing higher aggregate scoring in the analyzed dataset.

### Match Phases

The Death phase has the highest scoring rate, showing that teams generally accelerate their scoring during the final overs.

### Dismissals

Caught dismissals form the largest share of dismissals in the analyzed data.

## Project Structure

```text
IPL-Analytics-Project/
│
├── analysis/
│   └── IPL_Analytics_EDA.ipynb
│
├── data/
│   ├── cleaned_matches.csv
│   └── cleaned_deliveries.zip
│
├── images/
│   ├── team_wins.png
│   ├── season_runs.png
│   ├── top_batsmen.png
│   ├── top_bowlers.png
│   ├── toss_impact.png
│   ├── player_awards.png
│   ├── match_phase.png
│   └── dashboard_insights.png
│
├── report/
│
├── sql/
│   └── IPL_Custom_Analysis.sql
│
├── clean_data.py
├── inspect_data.py
├── load_to_mysql.py
├── reload_matches.py
├── ipl.pbix
└── README.md
```

## How to Run

### 1. Clone the Repository

```bash
git clone https://github.com/inishant01/IPL-Analytics-Project.git
cd IPL-Analytics-Project
```

### 2. Install Python Dependencies

```bash
pip install pandas matplotlib
```

Additional packages can be installed depending on the analysis notebook.

### 3. Prepare MySQL

Create the database:

```sql
CREATE DATABASE ipl_analytics;
USE ipl_analytics;
```

Load the cleaned datasets into the required tables.

### 4. Run SQL Analysis

Open:

```text
sql/IPL_Custom_Analysis.sql
```

and execute the queries in MySQL 8.

### 5. Open Power BI Dashboard

Open:

```text
ipl.pbix
```

in Power BI Desktop to explore the interactive dashboard.

## Project Contributions

This project includes additional analytical work focused on:

- Custom SQL analysis
- Exploratory data analysis
- Additional visualizations
- Toss-impact analysis
- Season scoring analysis
- Match-phase analysis
- Player performance analysis
- Documentation and project reporting

## Limitations

- The analysis is based on the available IPL historical dataset.
- Historical trends do not necessarily predict future IPL results.
- Toss impact can be influenced by venue, conditions, team strength and other factors.
- Some teams have played fewer matches than long-established franchises.
- Player statistics can be affected by the number of matches and seasons played.

## Future Improvements

Possible future improvements include:

- Add advanced player performance metrics.
- Build player-vs-player comparisons.
- Add venue and weather conditions.
- Develop machine-learning models for match prediction.
- Add real-time IPL data.
- Improve the Power BI dashboard with additional interactive filters.
- Analyze team performance under different match conditions.

## Conclusion

The IPL Performance Analytics project demonstrates how a large sports dataset can be transformed into meaningful insights using **Python, MySQL, SQL, EDA, and Power BI**.

The analysis provides insights into team performance, player statistics, toss decisions, scoring patterns, bowling performance, and season-wise trends.

The combination of database querying and visualization makes the project useful for understanding historical IPL performance and identifying important patterns in cricket data.

## Repository

GitHub:

https://github.com/inishant01/IPL-Analytics-Project

## Reference and Acknowledgement

The project structure and some existing resources were used as a reference for developing this analysis. Additional SQL analysis, EDA visualizations, documentation, and reporting were added as part of this project work.

Where required, the original source/reference should be acknowledged according to the course or instructor's requirements.

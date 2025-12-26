# CalvinBall League Explorer
# An interactive dashboard for exploring the beautiful chaos of CalvinBall
#
# "The only permanent rule is that you can't play it the same way twice!"

library(shiny)
library(bslib)
library(dplyr)
library(ggplot2)
library(readr)
library(DT)
library(plotly)

# Load data
players <- read_csv("../data/players.csv", show_col_types = FALSE)
teams <- read_csv("../data/teams.csv", show_col_types = FALSE)
games <- read_csv("../data/games.csv", show_col_types = FALSE)
player_stats <- read_csv("../data/player_stats.csv", show_col_types = FALSE)

# Define UI
ui <- page_navbar(
  title = "🎲 CalvinBall League Explorer",
  theme = bs_theme(
    preset = "bootstrap",
    primary = "#FF6B35",
    secondary = "#004E89",
    success = "#1BB55C",
    info = "#FFD23F",
    warning = "#E07A5F",
    danger = "#C73E1D",
    base_font = font_google("Open Sans"),
    heading_font = font_google("Comic Neue", wght = 700)
  ),

  # Overview Tab
  nav_panel(
    title = "Overview",
    icon = icon("home"),
    layout_columns(
      col_widths = c(12, 6, 6, 12),

      card(
        card_header("Welcome to CalvinBall!"),
        markdown("
### The Only Sport Where Chaos is the Rule

> *\"The only permanent rule is that you can't play it the same way twice!\"* - Calvin

This dashboard explores three seasons of CalvinBall League data, featuring:
- **Wickets scored** (because why not cricket terminology?)
- **Opposite touchdowns** (can be negative!)
- **Time reversal bonuses** (for when you declare a time-reversal zone)
- **Style points** (because flair matters)
- And six more equally absurd metrics!

**⚠️ DISCLAIMER**: All data is completely synthetic and AI-generated for demonstration purposes.
        ")
      ),

      value_box(
        title = "Total Games",
        value = nrow(games),
        showcase = icon("baseball"),
        theme = "primary"
      ),

      value_box(
        title = "Active Players",
        value = nrow(players),
        showcase = icon("users"),
        theme = "success"
      ),

      card(
        card_header("Score Distribution: Pure Chaos"),
        plotlyOutput("overview_score_dist", height = "400px")
      )
    )
  ),

  # Team Performance Tab
  nav_panel(
    title = "Teams",
    icon = icon("people-group"),
    layout_sidebar(
      sidebar = sidebar(
        title = "Team Selection",
        selectInput(
          "selected_team",
          "Choose a Team:",
          choices = setNames(teams$team_id, teams$team_name),
          selected = teams$team_id[1]
        ),
        hr(),
        uiOutput("team_info")
      ),

      layout_columns(
        col_widths = c(12, 6, 6),

        card(
          card_header("Team Score History"),
          plotlyOutput("team_scores", height = "350px")
        ),

        card(
          card_header("Offense vs Defense"),
          plotlyOutput("team_off_def", height = "350px")
        ),

        card(
          card_header("Scoring System Performance"),
          plotlyOutput("team_scoring_systems", height = "350px")
        )
      )
    )
  ),

  # Player Stats Tab
  nav_panel(
    title = "Players",
    icon = icon("user"),
    layout_columns(
      col_widths = c(12, 6, 6),

      card(
        card_header("Player Statistics"),
        card_body(
          DTOutput("player_table")
        )
      ),

      card(
        card_header("Style Points Leaders"),
        plotlyOutput("style_leaders", height = "400px")
      ),

      card(
        card_header("The Opposite Touchdown Paradox"),
        plotlyOutput("opp_td_leaders", height = "400px")
      )
    )
  ),

  # Chaos Analytics Tab
  nav_panel(
    title = "Chaos Analytics",
    icon = icon("chart-line"),
    layout_columns(
      col_widths = c(4, 4, 4, 6, 6, 12),

      value_box(
        title = "Negative Score Games",
        value = sum(games$score_home < 0 | games$score_away < 0),
        showcase = icon("arrow-down"),
        theme = "danger"
      ),

      value_box(
        title = "Extreme Score Games",
        value = sum(games$score_home > 1000 | games$score_away > 1000),
        showcase = icon("arrow-up"),
        theme = "warning"
      ),

      value_box(
        title = "Tied Games",
        value = sum(is.na(games$winner)),
        showcase = icon("equals"),
        theme = "info"
      ),

      card(
        card_header("Scoring Systems Distribution"),
        plotlyOutput("scoring_systems", height = "350px")
      ),

      card(
        card_header("Song Quality Distribution"),
        plotlyOutput("song_quality", height = "350px")
      ),

      card(
        card_header("The Wickets-Mask-Flags Trinity"),
        card_body(
          markdown("
#### Searching for Patterns in the Chaos

This scatter plot explores the relationship between three of CalvinBall's most confusing metrics:
wickets scored, mask points, and flag captures. Spoiler: There probably isn't much correlation.
          "),
          plotlyOutput("trinity_plot", height = "400px")
        )
      )
    )
  )
)

# Define server logic
server <- function(input, output, session) {

  # Overview - Score Distribution
  output$overview_score_dist <- renderPlotly({
    all_scores <- c(games$score_home, games$score_away)

    p <- ggplot(data.frame(score = all_scores), aes(x = score)) +
      geom_histogram(bins = 50, fill = "#FF6B35", alpha = 0.7) +
      labs(
        title = "CalvinBall Score Distribution",
        x = "Score",
        y = "Frequency"
      ) +
      theme_minimal()

    ggplotly(p) %>%
      layout(hovermode = "x unified")
  })

  # Team Info Sidebar
  output$team_info <- renderUI({
    team_data <- teams %>% filter(team_id == as.numeric(input$selected_team))

    wins <- games %>%
      filter(winner == as.numeric(input$selected_team)) %>%
      nrow()

    losses <- games %>%
      filter((team_home == as.numeric(input$selected_team) |
              team_away == as.numeric(input$selected_team)) &
             winner != as.numeric(input$selected_team) &
             !is.na(winner)) %>%
      nrow()

    tagList(
      h4(team_data$team_name),
      p(strong("Record:"), paste(wins, "-", losses)),
      p(strong("Win %:"), scales::percent(wins / (wins + losses), accuracy = 0.1))
    )
  })

  # Team Score History
  output$team_scores <- renderPlotly({
    team_games <- games %>%
      filter(team_home == as.numeric(input$selected_team) |
             team_away == as.numeric(input$selected_team)) %>%
      mutate(
        team_score = ifelse(team_home == as.numeric(input$selected_team),
                            score_home, score_away),
        opp_score = ifelse(team_home == as.numeric(input$selected_team),
                           score_away, score_home)
      )

    p <- ggplot(team_games, aes(x = date)) +
      geom_line(aes(y = team_score, color = "Team Score"), linewidth = 1) +
      geom_line(aes(y = opp_score, color = "Opponent Score"), linewidth = 1) +
      geom_hline(yintercept = 0, linetype = "dashed", alpha = 0.5) +
      scale_color_manual(values = c("Team Score" = "#FF6B35",
                                     "Opponent Score" = "#004E89")) +
      labs(
        title = "Score History Over Time",
        x = "Date",
        y = "Score",
        color = ""
      ) +
      theme_minimal() +
      theme(legend.position = "bottom")

    ggplotly(p) %>%
      layout(hovermode = "x unified")
  })

  # Team Offense vs Defense
  output$team_off_def <- renderPlotly({
    team_offense <- games %>%
      filter(team_home == as.numeric(input$selected_team)) %>%
      summarise(avg_scored = mean(score_home))

    team_defense <- games %>%
      filter(team_home == as.numeric(input$selected_team)) %>%
      summarise(avg_allowed = mean(score_away))

    data <- data.frame(
      Metric = c("Avg Points Scored", "Avg Points Allowed"),
      Value = c(team_offense$avg_scored, team_defense$avg_allowed)
    )

    p <- ggplot(data, aes(x = Metric, y = Value, fill = Metric)) +
      geom_col(show.legend = FALSE) +
      scale_fill_manual(values = c("#1BB55C", "#C73E1D")) +
      labs(
        title = "Offensive & Defensive Performance",
        x = "",
        y = "Average Score"
      ) +
      theme_minimal()

    ggplotly(p)
  })

  # Team Scoring Systems
  output$team_scoring_systems <- renderPlotly({
    team_games <- games %>%
      filter(team_home == as.numeric(input$selected_team) |
             team_away == as.numeric(input$selected_team)) %>%
      mutate(
        won = (!is.na(winner) & winner == as.numeric(input$selected_team))
      )

    scoring_performance <- team_games %>%
      group_by(scoring_type) %>%
      summarise(
        wins = sum(won),
        total = n(),
        win_pct = wins / total
      )

    p <- ggplot(scoring_performance, aes(x = reorder(scoring_type, win_pct),
                                          y = win_pct)) +
      geom_col(fill = "#FFD23F") +
      coord_flip() +
      scale_y_continuous(labels = scales::percent_format()) +
      labs(
        title = "Win % by Scoring System",
        x = "Scoring Type",
        y = "Win Percentage"
      ) +
      theme_minimal()

    ggplotly(p)
  })

  # Player Table
  output$player_table <- renderDT({
    player_summary <- player_stats %>%
      group_by(player_id) %>%
      summarise(
        games = n(),
        avg_style = round(mean(style_points), 1),
        avg_wickets = round(mean(wickets_scored), 1),
        avg_opp_td = round(mean(opposite_touchdowns), 1),
        avg_song = round(mean(song_quality_score), 1)
      ) %>%
      left_join(players, by = "player_id") %>%
      left_join(teams, by = "team_id") %>%
      select(player_name, team_name, games, avg_style, avg_wickets,
             avg_opp_td, avg_song) %>%
      arrange(desc(avg_style))

    datatable(
      player_summary,
      colnames = c("Player", "Team", "Games", "Style Pts", "Wickets",
                   "Opp TD", "Song Quality"),
      options = list(pageLength = 15, scrollX = TRUE),
      rownames = FALSE
    ) %>%
      formatStyle(
        'avg_style',
        background = styleColorBar(range(player_summary$avg_style), '#FF6B35'),
        backgroundSize = '100% 90%',
        backgroundRepeat = 'no-repeat',
        backgroundPosition = 'center'
      )
  })

  # Style Points Leaders
  output$style_leaders <- renderPlotly({
    style_leaders <- player_stats %>%
      group_by(player_id) %>%
      summarise(avg_style = mean(style_points)) %>%
      left_join(players, by = "player_id") %>%
      arrange(desc(avg_style)) %>%
      head(10)

    p <- ggplot(style_leaders, aes(x = avg_style, y = reorder(player_name, avg_style))) +
      geom_col(fill = "#FF6B35", alpha = 0.8) +
      labs(
        title = "Top 10 Style Point Leaders",
        subtitle = "The artists of chaos",
        x = "Average Style Points",
        y = ""
      ) +
      theme_minimal()

    ggplotly(p)
  })

  # Opposite TD Leaders
  output$opp_td_leaders <- renderPlotly({
    opp_td_leaders <- player_stats %>%
      group_by(player_id) %>%
      summarise(avg_opp_td = mean(opposite_touchdowns)) %>%
      left_join(players, by = "player_id") %>%
      arrange(desc(avg_opp_td)) %>%
      head(10)

    p <- ggplot(opp_td_leaders, aes(x = avg_opp_td,
                                     y = reorder(player_name, avg_opp_td))) +
      geom_col(fill = "#1BB55C", alpha = 0.8) +
      labs(
        title = "Top 10 Opposite TD Leaders",
        subtitle = "Remember: these can be negative!",
        x = "Average Opposite Touchdowns",
        y = ""
      ) +
      theme_minimal()

    ggplotly(p)
  })

  # Scoring Systems Distribution
  output$scoring_systems <- renderPlotly({
    scoring_counts <- games %>%
      count(scoring_type) %>%
      arrange(desc(n))

    p <- ggplot(scoring_counts, aes(x = n, y = reorder(scoring_type, n))) +
      geom_col(fill = "#004E89", alpha = 0.8) +
      labs(
        title = "Games by Scoring System",
        x = "Number of Games",
        y = "Scoring Type"
      ) +
      theme_minimal()

    ggplotly(p)
  })

  # Song Quality Distribution
  output$song_quality <- renderPlotly({
    p <- ggplot(player_stats, aes(x = song_quality_score)) +
      geom_histogram(bins = 30, fill = "#FFD23F", color = "#004E89", alpha = 0.8) +
      geom_vline(xintercept = c(3, 6), linetype = "dashed", color = "#C73E1D") +
      labs(
        title = "Victory Song Quality Distribution",
        subtitle = "You shall be judged!",
        x = "Song Quality Score (0-10)",
        y = "Frequency"
      ) +
      theme_minimal()

    ggplotly(p)
  })

  # Trinity Plot
  output$trinity_plot <- renderPlotly({
    trinity_stats <- player_stats %>%
      group_by(player_id) %>%
      summarise(
        wickets = mean(wickets_scored),
        mask_pts = mean(mask_points),
        flags = mean(flag_captures)
      )

    p <- ggplot(trinity_stats, aes(x = wickets, y = mask_pts, size = flags)) +
      geom_point(alpha = 0.5, color = "#FF6B35") +
      labs(
        x = "Average Wickets Scored",
        y = "Average Mask Points",
        size = "Avg Flag Captures"
      ) +
      theme_minimal()

    ggplotly(p)
  })
}

# Run the application
shinyApp(ui = ui, server = server)

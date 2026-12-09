library(tidyverse)
library(lubridate)

# ---------------------------------------------------------
# 1. LOAD & COMBINE TWO MATCHING MONTHS (UPDATE FILENAMES)
# ---------------------------------------------------------

id_cols <- cols(
  ride_id          = col_character(),
  start_station_id = col_character(),
  end_station_id   = col_character()
)

df_2024 <- read_csv("202411-capitalbikeshare-tripdata.csv", col_types = id_cols, show_col_types = FALSE) %>%
  mutate(period = "Nov 2024")

df_2026 <- read_csv("202611-capitalbikeshare-tripdata.csv", col_types = id_cols, show_col_types = FALSE) %>%
  mutate(period = "Nov 2026")

trips <- bind_rows(df_2024, df_2026) %>%
  mutate(
    started_at = ymd_hms(started_at),
    ended_at   = ymd_hms(ended_at),
    duration_min = as.numeric(difftime(ended_at, started_at, units = "mins")),
    day_type   = ifelse(wday(started_at) %in% c(1, 7), "Weekend", "Weekday"),
    hour       = hour(started_at),
    bike_type  = ifelse(rideable_type == "electric_bike", "E-Bike", "Classic Bike")
  ) %>%
  # Filter out erroneous trips under 1 minute or over 24 hours
  filter(duration_min >= 1, duration_min <= 1440)

# ---------------------------------------------------------
# 2. PRINT KEY STORY NUMBERS
# ---------------------------------------------------------

# Total trips & overall growth
trips %>% count(period)

# E-bike vs. Classic Bike share (%)
bike_share <- trips %>%
  count(period, bike_type) %>%
  group_by(period) %>%
  mutate(pct = round(n / sum(n) * 100, 1))
print(bike_share)

# Member vs. Casual rider share (%)
rider_share <- trips %>%
  count(period, member_casual) %>%
  group_by(period) %>%
  mutate(pct = round(n / sum(n) * 100, 1))
print(rider_share)

# Top 5 busiest starting stations in the latest month
top_stations <- df_2026 %>%
  filter(!is.na(start_station_name)) %>%
  count(start_station_name, sort = TRUE) %>%
  slice(1:5)
print(top_stations)

# ---------------------------------------------------------
# 3. CHART 1: Hourly Commute Curve (Weekday vs. Weekend)
# ---------------------------------------------------------

hourly_commute <- df_2026 %>%
  mutate(
    started_at = ymd_hms(started_at),
    day_type   = ifelse(wday(started_at) %in% c(1, 7), "Weekend", "Weekday"),
    hour       = hour(started_at)
  ) %>%
  group_by(day_type, hour) %>%
  summarise(total_trips = n(), .groups = "drop") %>%
  group_by(day_type) %>%
  mutate(pct_of_day = total_trips / sum(total_trips) * 100)

ggplot(hourly_commute, aes(x = hour, y = pct_of_day, color = day_type)) +
  geom_line(linewidth = 1.2) +
  geom_point(size = 2) +
  scale_x_continuous(breaks = seq(0, 23, 3), labels = c("12am", "3am", "6am", "9am", "12pm", "3pm", "6pm", "9pm")) +
  scale_y_continuous(labels = function(x) paste0(round(x, 1), "%")) +
  scale_color_manual(values = c("Weekday" = "#d95f02", "Weekend" = "#2b5c8f")) +
  labs(
    title = "Bikeshare Commuting Peaks Sharply at 8 AM and 5 PM on Weekdays",
    subtitle = "Share of daily Capital Bikeshare trips by hour of day (Weekday vs. Weekend)",
    x = NULL,
    y = "Share of Daily Trips",
    color = NULL,
    caption = "Source: Capital Bikeshare System Data | Analysis by Aimee Dastin"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    legend.position = "top",
    plot.title = element_text(face = "bold", size = 14.5),
    plot.subtitle = element_text(color = "#444444", size = 11, margin = margin(b = 10)),
    plot.caption = element_text(color = "#666666", size = 9, margin = margin(t = 12)),
    panel.grid.minor = element_blank()
  )

ggsave("chart1_commute_peaks.png", width = 8.5, height = 5, dpi = 300)

# ---------------------------------------------------------
# 4. CHART 2: E-Bike Share Growth (2024 vs. 2026)
# ---------------------------------------------------------

ggplot(bike_share, aes(x = period, y = pct, fill = bike_type)) +
  geom_col(position = position_dodge(width = 0.65), width = 0.55) +
  geom_text(
    aes(label = sprintf("%.1f%%", pct)),
    position = position_dodge(width = 0.65),
    vjust = -0.5,
    fontface = "bold",
    size = 4
  ) +
  scale_y_continuous(limits = c(0, 85), labels = function(x) paste0(x, "%")) +
  scale_fill_manual(values = c("Classic Bike" = "#8da0cb", "E-Bike" = "#e06d53")) +
  labs(
    title = "Electric Bikes Now Account for a Growing Share of D.C. Bikeshare Rides",
    subtitle = "Share of total Capital Bikeshare trips by bicycle type (Two-Year Comparison)",
    x = NULL,
    y = "Share of Total Trips",
    fill = NULL,
    caption = "Source: Capital Bikeshare System Data | Analysis by Aimee Dastin"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    legend.position = "top",
    plot.title = element_text(face = "bold", size = 14.5),
    plot.subtitle = element_text(color = "#444444", size = 11, margin = margin(b = 10)),
    plot.caption = element_text(color = "#666666", size = 9, margin = margin(t = 12)),
    panel.grid.minor = element_blank()
  )

ggsave("chart2_ebike_share.png", width = 8, height = 5, dpi = 300)

library(tidyverse)

evap <- read_csv("lake_mead_evap.csv")

# Convert to long format for ggplot 
evap_long <- evap %>%
  select(-`Pan Evaporation (in)`) %>%   # remove the column
  pivot_longer(
    cols = -Month,
    names_to = "Method",
    values_to = "Evap_in"
  )

# Plot
ggplot(evap_long, aes(x = Month, y = Evap_in, color = Method, group = Method)) +
  geom_line(linewidth = 1) +
  geom_point(size = 2) +
  labs(
    x = "Month",
    y = "Evaporation (in)",
    color = "Method"
  ) +
  theme(legend.position = "bottom")


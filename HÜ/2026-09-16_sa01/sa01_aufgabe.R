# Aufgabe SA-01 — Daten visualisieren

library(tidyverse)

# Falls palmerpenguins installiert ist, nutzen; sonst auf R-4.5-Datensatz zurückgreifen
if (requireNamespace("palmerpenguins", quietly = TRUE)) {
  penguins_df <- palmerpenguins::penguins
} else {
  penguins_df <- datasets::penguins |>
    rename(
      bill_length_mm = bill_len,
      bill_depth_mm = bill_dep,
      flipper_length_mm = flipper_len,
      body_mass_g = body_mass
    )
}

# 1. Setup + erstes Ritual
glimpse(penguins_df)

# 2. Die Grammatik übertragen
p2 <- ggplot(penguins_df,
             aes(x = flipper_length_mm, y = body_mass_g, color = species)) +
  geom_point(na.rm = TRUE) +
  labs(x = "Flossengröße (mm)", y = "Körpermasse (g)")

ggsave("plot_02_flosse_masse.png", p2, width = 7, height = 4.5, dpi = 150)

# Mittelwert der Körpermasse je Art zur Kontrolle
penguins_df |>
  group_by(species) |>
  summarise(mean_mass = mean(body_mass_g, na.rm = TRUE), .groups = "drop") |>
  print()

# 3a. Vergleich color im geom_point() vs. aes()
p3a_1 <- ggplot(penguins_df, aes(x = species, y = body_mass_g)) +
  geom_point(color = "red", na.rm = TRUE)
p3a_2 <- ggplot(penguins_df, aes(x = species, y = body_mass_g, color = species)) +
  geom_point(na.rm = TRUE)

ggsave("plot_03a_rot.png", p3a_1, width = 6, height = 4, dpi = 150)
ggsave("plot_03a_species.png", p3a_2, width = 6, height = 4, dpi = 150)

# 4. Eigene Frage: Zusammenhang Schnabellänge vs. Schnabeltiefe nach Art
p4 <- ggplot(penguins_df,
             aes(x = bill_length_mm, y = bill_depth_mm, color = species)) +
  geom_point(na.rm = TRUE) +
  geom_smooth(method = "lm", se = FALSE, na.rm = TRUE) +
  labs(
    title = "Schnabellänge vs. Schnabeltiefe nach Pinguinart",
    x = "Schnabellänge (mm)",
    y = "Schnabeltiefe (mm)",
    color = "Art"
  )

ggsave("plot_04_schnabel.png", p4, width = 7, height = 4.5, dpi = 150)

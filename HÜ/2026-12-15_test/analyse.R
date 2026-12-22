# Praxistest PMM — 5AHWIT — Aufgabe 1: Teiglinge in der Bäckerei

library(tidyverse)

# 1. Einlesen (Semikolon-getrennt, Komma als Dezimalzeichen)
teiglinge <- read_csv2("daten/teiglinge.csv")

# Kontrolle der ersten Zeilen
print(head(teiglinge))

# 2. Neue Spalte is_ok: Sollgewicht 80 g +/- 1,5 g (78,5 g bis 81,5 g)
teiglinge <- teiglinge |>
  mutate(
    is_ok = if_else(
      is.na(gewicht_g),
      NA_character_,
      if_else(gewicht_g >= 78.5 & gewicht_g <= 81.5, "in_Toleranz", "ausserhalb")
    )
  )

# 3. Kreuztabelle Backlinie x is_ok und Chi-Quadrat-Test
tab <- table(teiglinge$linie, teiglinge$is_ok)
print(tab)

test_ergebnis <- chisq.test(tab)
print(test_ergebnis)

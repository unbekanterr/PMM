# Aufgabe SA-01 — Daten visualisieren

Name: Enzo &nbsp;&nbsp;&nbsp; Abgabe: 2026-09-16 (nachgereicht)

**Lektüre:** R4DS 2e, [Kap. 1 Data visualization](https://r4ds.hadley.nz/data-visualize.html)
und [Kap. 2 Workflow: basics](https://r4ds.hadley.nz/workflow-basics.html) —
lies sie zuerst, die Aufgaben bauen darauf auf.

---

## 1. Setup + erstes Ritual

Installiere `tidyverse` und `palmerpenguins` (falls noch nicht geschehen) und
führe aus:

```r
library(tidyverse)
library(palmerpenguins)

glimpse(penguins)
```

- Wie viele Zeilen (Pinguine)? **344** &nbsp; Wie viele Spalten? **8**
- Welchen Typ hat `species`? **`fct` (Factor)** &nbsp; `body_mass_g`? **`int` (Integer)**
- Worin unterscheiden sich `install.packages("tidyverse")` und
  `library(tidyverse)` — wann brauchst du welches? **`install.packages("tidyverse")` lädt das Paket einmalig aus dem Internet herunter und installiert es auf dem Rechner. `library(tidyverse)` lädt das bereits installierte Paket in die aktuelle R-Sitzung und muss in jedem neuen Skript bzw. jeder neuen Sitzung aufgerufen werden.**

---

## 2. Die Grammatik übertragen

Baue im **Skript** (nicht in der Konsole!) diesen Plot nach — er nutzt
dieselbe Grammatik wie das Ziel-Bild der Stunde, aber andere Spalten:

```r
ggplot(penguins,
       aes(x = flipper_length_mm, y = body_mass_g, color = species)) +
  geom_point() +
  labs(x = "Flossengröße (mm)", y = "Körpermasse (g)")
```

- Steigt die Körpermasse mit der Flossengröße für **alle drei Arten**? **Ja, bei allen drei Arten (`Adelie`, `Chinstrap` und `Gentoo`) steigt die Körpermasse tendenziell mit zunehmender Flossenlänge.**
- Welche Art ist am schwersten? **`Gentoo`** (im Durchschnitt rund 5076 g, während `Adelie` ~3701 g und `Chinstrap` ~3733 g wiegen).

---

## 3. Vorhersagen (ohne R — erst hinschreiben!)

**a)** Was unterscheidet diese beiden Zeilen im Ergebnis?

```r
ggplot(penguins, aes(x = species, y = body_mass_g)) + geom_point(color = "red")
ggplot(penguins, aes(x = species, y = body_mass_g, color = species)) + geom_point()
```

Vorhersage: **In der ersten Zeile werden alle Punkte einheitlich rot gefärbt (ohne Legende). In der zweiten Zeile wird die Farbe an die Spalte `species` gebunden, sodass jede Art eine eigene Farbe und eine Legende erhält.**

<br>R-Ergebnis (ausführen und vergleichen): **Bestätigt: Der erste Plot zeigt alle Punkte in Rot ohne Legende; der zweite Plot färbt `Adelie`, `Chinstrap` und `Gentoo` unterschiedlich ein und blendet rechts eine Farb-Legende ein.**

**b)** Was passiert, wenn du das `+` an den Zeilenanfang stellst?

```r
ggplot(penguins, aes(x = body_mass_g))
  + geom_histogram(binwidth = 250)
```

Vorhersage: **R erkennt das Ende der ersten Zeile als vollständigen Ausdruck, zeichnet den leeren `ggplot`-Hintergrund und wirft in der zweiten Zeile einen Fehler, weil `+ geom_histogram(...)` kein gültiger Anfang eines Ausdrucks ist.**

<br>R-Ergebnis: **Bestätigt: R gibt zuerst den leeren Plot aus und meldet dann `Fehler in +geom_histogram(binwidth = 250): ungültiges Argument für unären Operator` (engl. `invalid argument to unary operator`).**

---

## 4. Eine eigene Frage finden

Wähle zwei Zahlen-Spalten der Pinguine, die dich interessieren, und baue ein
Streudiagramm mit sinnvollen `labs()`-Achsentiteln. Ergänze `geom_smooth()`.

(Umgesetzt in `sa01_aufgabe.R` → `plot_04_schnabel.png` mit `bill_length_mm` und `bill_depth_mm`, eingefärbt nach `species`.)

- Deine Frage (in einem Satz): **Wie hängen Schnabellänge und Schnabeltiefe bei Pinguinen zusammen, wenn man die drei Arten getrennt betrachtet?**
- Was zeigt der Plot? (2 Sätze): **Innerhalb jeder einzelnen Pinguinart nimmt die Schnabeltiefe mit zunehmender Schnabellänge leicht zu (positive Trendlinien). Gleichzeitig trennen sich die drei Arten klar in eigene Punktwolken (z. B. haben `Gentoo`-Pinguine eher lange, aber flachere Schnäbel, während `Adelie`-Pinguine kürzere, tiefere Schnäbel haben).**
- Welcher Geom passt zu deiner Frage — Zusammenhang, Verteilung oder
  Zählen von Kategorien? Und warum passt der andere hier nicht? **Hier passt ein Streudiagramm (`geom_point()` + `geom_smooth()`) für einen Zusammenhang zwischen zwei numerischen Variablen. Ein Histogramm (Verteilung einer einzelnen Zahlenspalte) oder ein Balkendiagramm (Zählen von Kategorien) würde den Zusammenhang zwischen zwei Messwerten nicht direkt darstellen.**

---

## 5. Kapitel-Check (Kap. 2 — Workflow: basics)

Antworte in eigenen Worten (1–2 Sätze je Frage):

- Warum steht das `+` in `ggplot2` **immer am Zeilenende** — was würde auch
  technisch passieren, wenn du es ans Zeilenanfang stellst? Wie meldet sich R?

  **Steht das `+` am Zeilenende, weiß der R-Parser, dass der Ausdruck noch nicht fertig ist, und liest die nächste Zeile weiter. Steht es am Zeilenanfang, wertet R die erste Zeile sofort fertig aus und versucht dann in der nächsten Zeile, `+` als unäres Vorzeichen auf `geom_...()` anzuwenden, was zu `invalid argument to unary operator` führt.**

- Warum speichert man Werte mit `<-` in einem Skript, statt sie in der
  Konsole direkt auszurechnen?

  **Durch das Speichern in Objekten mit `<-` in einem Skript bleiben Daten, Zwischenergebnisse und Plots jederzeit reproduzierbar und nachvollziehbar. Man kann den Code bei Änderungen der Daten einfach erneut ausführen, statt alles neu in die Konsole tippen zu müssen.**

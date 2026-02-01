# 📄 Game Design Document: Spool Runner

## 1. Vision & Core Loop

* **Genre:** Strategisches Brettspiel (Ludo-Variante).
* **Thema:** 3D-Druck / Maker-Szene.
* **Plattform:** iPad Pro (Web-App / PWA).
* **Kern-Loop:** Würfeln -> Filamentrolle bewegen -> Kollisionen/Safe-Zonen prüfen -> Karma sammeln -> Ziel (Druckerfarm) erreichen.

## 2. Spielmechaniken & Regeln

### 2.1 Bewegung

* **Starthilfe:** Solange ein Spieler keine Figur im Spiel hat, darf er **3x hintereinander würfeln**, um eine **6** zu erhalten.
* **Bonuswurf:** Jede gewürfelte **6** berechtigt zu einem sofortigen weiteren Wurf.
* **Ziel:** Die "Druckerfarm" am Ende des Pfades. Alle Rollen müssen im Ziel ankommen.

### 2.2 Sicherheitssysteme (Safe-Zonen)

* **Wartungs-Felder (Statisch):** Fest markierte Felder auf dem Board, auf denen keine Figur geschlagen werden kann. Mehrere Spieler können hier gleichzeitig stehen.
* **Filament-Wall (Dynamisch):** Befinden sich mindestens **2 Spielfiguren der gleichen Farbe** auf einer Position, ist diese Position für diesen Spieler "Safe". Gegner können hier nicht landen/schlagen.
* **Vibrationsevent:** Schlägt ein Spieler in Folge **3 gegnerische Figuren**, wird eine "Druckbett-Kalibrierung" ausgelöst. Die statischen Safe-Zonen verschieben sich zufällig auf dem Pfad.

### 2.3 Das GoodKarma-System

* **Mechanik:** Ein Spieler erhält Karma-Punkte durch einen "Mercy Move" (Gnaden-Zug). Das passiert, wenn ein Spieler einen Gegner schlagen könnte, sich aber bewusst für den Zug einer anderen Figur entscheidet.
* **Belohnung:** Ab einem Schwellenwert (z.B. 3 Punkte) wird der **"Dual-Extruder-Modus"** aktiv. Der Spieler darf mit zwei Würfeln gleichzeitig operieren und das bessere Ergebnis wählen.

## 3. Visuelles Design (Pixel-Art)

* **Stil:** 32x32 Pixel Sprites, technischer Look.
* **Farbpaletten (Filament-Typen):**
    * **Spieler 1:** PLA-Rot (Klassisches Signalrot)
    * **Spieler 2:** PETG-Blau (Transparentes Dunkelblau)
    * **Spieler 3:** ABS-Grün (Neon-Grün)
    * **Spieler 4:** ASA-Gelb (Industrie-Gelb)
* **UI:** Inspiriert von 3D-Drucker-Displays (Marlin/Klipper-Look), kontrastreich für das iPad Pro.

## 4. Technische Architektur (Godot 4)

* **Szenen-Hierarchie:**
    * `Main.tscn`: Globaler Game-State und Rundenlogik.
    * `Board.tscn`: Pfad-Logik und visuelle Darstellung des Spielfelds.
    * `Spool.tscn`: Spielfigur-Logik mit State-Machine (Idle, Moving, Safe).
* **Kommunikation:** Signal-basiert (z.B. `signal piece_captured`, `signal karma_increased`).
* **Export:** HTML5 / WebAssembly für die Nutzung als PWA auf dem iPad.
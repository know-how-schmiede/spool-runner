# Spool Runner 🧵🏃

**Spool Runner** ist ein strategisches Brettspiel im 3D-Druck-Stil, entwickelt mit der **Godot Engine**. Anstatt klassischer Pöppel treten Spieler mit Filamentrollen gegeneinander an, um ihre Druckerfarm zu bestücken.

## 🛠 Das Thema
* **Spielfiguren:** Detaillierte Filamentrollen (Spools).
* **Startpunkt:** Das Filamentlager (Anlieferung).
* **Ziel:** Die Druckerfarm (Home). Wer zuerst alle Rollen in die Drucker eingelegt hat, gewinnt.

## 🎲 Besondere Spielregeln

1. **Startphase:** Spieler dürfen 3x würfeln, solange keine Figur im Spiel ist. Eine 6 bringt eine Rolle auf das Feld.
2. **Bonus-Wurf:** Jede 6 erlaubt einen weiteren Wurf.
3. **Safe-Zonen:** - Festgelegte "Wartungs-Felder" auf dem Brett bieten Schutz vor dem Schlagen.
   - **Team-Wall:** Wenn 2 Rollen der gleichen Farbe auf einem Feld stehen, ist diese Position sicher.
4. **GoodKarma-System:** Spieler erhalten Karma-Punkte, wenn sie darauf verzichten, einen Gegner zu schlagen. Hohes Karma schaltet den "Dual-Extruder-Modus" (Zweitwürfel) frei.
5. **Dynamisches Board:** Schlägt ein Spieler 3 Gegner in Folge, "vibriert das Druckbett" und die Safe-Zonen verschieben sich zufällig.

## 🚀 Technisches Setup
- **Engine:** Godot 4.x
- **Grafik:** Pixel-Art (32x32 Sprites)
- **Plattform:** Web-Export (PWA für iPad Pro)
- **Workflow:** VS Code + Codex + GitHub Desktop

---
*Entwickelt als modernes Hommage an klassische Laufspiele mit einem Fokus auf strategisches Karma.*

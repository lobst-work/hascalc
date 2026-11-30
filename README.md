# HasCalc

Ein Rechner für das Terminal, geschrieben in Haskell, der Schritt für Schritt
zu einer kleinen Programmiersprache wächst.

> **Status:** In Entwicklung – semesterbegleitendes Lernprojekt (WS 2026/27).

## So soll es aussehen

```
> 3 + 4 * 2
11
> let x = 5
x = 5
> x * 2
10
```

## Funktionen

- [ ] Grundrechenarten (`+`, `-`, `*`, `/`) mit Kommazahlen
- [ ] Punkt-vor-Strich und Klammern
- [ ] Verständliche Fehlermeldungen statt Absturz
- [ ] Interaktiver Modus: mehrere Eingaben nacheinander, Beenden mit `:q`
- [ ] Variablen mit `let`

## Starten

Voraussetzung: [GHC und Cabal](https://www.haskell.org/ghcup/) (am einfachsten über GHCup) sowie Git.

```
git clone https://github.com/lobst-work/hascalc.git
cd hascalc
cabal run
```

## Was ich dabei lerne

Dieses Projekt begleitet meine Vorlesung zur funktionalen Programmierung. Ich setze dabei das Gelernte direkt praktisch um: Eingaben in Bausteine zerlegen (Tokenizer), ihre Struktur erkennen (Parser) und Ausdrücke auswerten (Interpreter) - inklusive sauberer Fehlerbehandlung mit Haskells Typsystem.

# Programming Exercises

Diese Sammlung gibt einen Einblick in meine Programmierarbeit im Studium der Wirtschaftsmathematik an der TU Berlin. Sie enthält ausgewählte Lösungen aus Computerorientierter Mathematik I und II.

Die Python-Aufgaben stammen aus dem ersten Semester und behandeln grundlegende mathematische Algorithmen. Die Julia-Aufgaben aus dem zweiten Semester bauen darauf auf und umfassen umfangreichere Datenstrukturen und deren Anwendungen.

## Python

| Datei | Inhalt |
| --- | --- |
| `python/PA06.py` | Prüfen einer Knotenfolge auf die einmalige Nutzung aller Kanten und Ergänzen von Kanten für eine Eulertour in einem zusammenhängenden Graphen. |
| `python/PA07.py` | Einlesen eines Labyrinths und Berechnen der kürzesten Entfernung zwischen zwei Punkten mit Breitensuche. |
| `python/PA11.py` | LU-Zerlegung und Lösen linearer Gleichungssysteme durch Vorwärts- und Rückwärtseinsetzen. |

Die LU-Zerlegung folgt den Aufgabenannahmen mit ganzzahliger Zerlegung und ganzzahligen Lösungen. Sie verwendet keine Pivotisierung und ist kein allgemeiner numerischer Gleichungssystemlöser.

Für die Labyrinthsuche liegt eine kleine Eingabedatei `python/labyrinth.dat` bei. `P` bezeichnet passierbare Felder und `U` Hindernisse. Die Koordinaten beginnen bei 0. Ohne expliziten Dateipfad wird `labyrinth.dat` im aktuellen Arbeitsverzeichnis gesucht.

## Julia

| Datei | Inhalt |
| --- | --- |
| `julia/PA03.jl` | Eigene Min- und Max-Heaps sowie Berechnen des laufenden Medians eines Datenstroms mit zwei Heaps. |
| `julia/PA05.jl` | Huffman-Codierung mit Zeichenhäufigkeiten, Baumkonstruktion sowie Kodieren und Dekodieren von Texten. |

## Verwendung

Benötigt werden Python 3 beziehungsweise Julia. Die Aufgaben verwenden keine externen Pakete. Die Dateien definieren Funktionen, die nach dem Import in Python beziehungsweise nach dem Laden mit `include` in Julia aufgerufen werden können. PA05 enthält zusätzlich Tests, die beim Laden ausgeführt werden.

Die Lösungen richten sich nach den Eingabeannahmen der jeweiligen Studienaufgabe und sind als eigenständige Arbeitsproben gedacht. Die Aufgabenblätter und Lehrnotebooks sind nicht Teil dieses Repositorys.

## Autor

Lennart Kaßburg

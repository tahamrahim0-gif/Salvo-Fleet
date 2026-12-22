# Salvo Fleet

A C++ terminal game for two players sharing a keyboard or one player against the computer. Each fleet starts with **six shots per turn**. Every ship you lose costs you a shot on future turns.

![A six-shot salvo with a hit at row 4, column 4 and five misses](docs/screenshots/battle.png)

| Main menu | Fleet placement |
| --- | --- |
| ![Game menu](docs/screenshots/menu.png) | ![Five ships in cyan on a ten by ten grid](docs/screenshots/fleet.png) |

These screenshots show the compiled Linux build running in an xterm.js terminal. The center grid shows the latest salvo. The side grids track shots across turns.

## Run it

[Download the ZIP](https://github.com/tahamrahim0-gif/Salvo-Fleet/archive/refs/heads/main.zip) and extract it. Use a terminal about 156 columns wide and 31 rows tall so the boards fit side by side.

**Windows** — Install MinGW-w64 with `g++` on PATH, then double-click `play.bat`.

**Linux or macOS** — From the project folder, run

```sh
g++ -std=c++17 -O2 BattleShip.cpp -o salvo
./salvo
```

## Play a match

1. Press **1** and Enter to start. Choose **1** for two players or **2** for a computer opponent.
2. Choose a fleet color. Place the five ships manually or let the game pick their positions. For a shared screen, have the other player look away during placement.
3. Enter the row followed by the column, both from 0 to 9. For example, `4 7` fires at row 4, column 7. Use a different target for each shot.
4. Read the board after each salvo. **X** marks a hit, **O** a miss and **~** untargeted water. Sink all 17 enemy ship cells to win.

The fleet consists of an aircraft carrier (5), battleship (4), destroyer (3), submarine (3) and patrol boat (2).

## Source and testing

[BattleShip.cpp](BattleShip.cpp) is the portable version. It adds ANSI terminal colors outside Windows, validates placement bounds, honors the hide option on the final setup screen and ends a salvo when the last ship sinks. The leaderboard menu entry remains unfinished. Use numbers at numeric prompts. A nonnumeric entry ends the session.

[The original Windows source](original/BattleShip.cpp) is preserved unchanged with its contributor comments. Compile only the root source file.

Both game modes were played to completion using scripted input on Linux. Windows and macOS builds have not been tested.

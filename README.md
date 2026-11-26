# Maze Escape

**A Console Maze and Dodge Game in 32-bit x86 Assembly (MASM & Irvine32)**

![Language](https://img.shields.io/badge/Language-x86%20Assembly%20(MASM)-blue)
![Library](https://img.shields.io/badge/Library-Irvine32-informational)
![IDE](https://img.shields.io/badge/IDE-Visual%20Studio%202022-purple)
![Platform](https://img.shields.io/badge/Platform-Windows%20Console-lightgrey)

**Maze Escape** is a real-time console arcade game written entirely in 32-bit x86 Assembly using the Irvine32 library. Navigate through three progressively challenging mazes, evade patrolling enemies, race against the clock, and compete for a spot on a persistent Top 5 binary leaderboard.

---

## Features

* **Three Progressive Levels:** Each level features a distinct maze layout ($39 \times 15$ grid), unique wall color themes (**Blue**, **Magenta**, and **Cyan**), and escalating enemy movement speeds ($450\text{ ms}$, $380\text{ ms}$, and $300\text{ ms}$ intervals).
* **Flicker-Free Console Rendering:** Eliminates screen flicker by using targeted cursor positioning (`Gotoxy`) to erase and redraw only moving entities rather than clearing the entire console buffer every frame.
* **Dual-Timer Architecture:** Uses non-blocking keyboard polling (`ReadKey`) alongside millisecond delta timing (`GetMseconds`) so player inputs respond immediately while enemies patrol independently.
* **Live Head-Up Display (HUD):** Displays the active level, remaining lives (numeric and visual `*` indicators), total valid moves, and elapsed time in seconds.
* **Persistent Top 5 Leaderboard:** Automatically saves and loads high scores in a compact 100-byte binary file (`topscores.dat`) with built-in corruption and bounds validation.

---

## Controls & Game Legend

### Controls
| Key | Action |
| :--- | :--- |
| **`W`** / **`Up Arrow`** | Move Up |
| **`S`** / **`Down Arrow`** | Move Down |
| **`A`** / **`Left Arrow`** | Move Left |
| **`D`** / **`Right Arrow`** | Move Right |
| **`ESC`** | Quit current run and return to Main Menu |

### On-Screen Symbols
| Symbol | Color | Meaning |
| :--- | :--- | :--- |
| **`@`** | Yellow | **Player** — Navigate to the exit without getting caught |
| **`█`** (`0DBh`) | Blue / Magenta / Cyan | **Maze Wall** — Solid obstacle blocking movement |
| **`E`** | Light Green on Green | **Exit** — Reach this tile to complete the level |
| **`X`** | White on Red | **Enemy** — Patrols randomly; contact costs 1 life and resets positions |

---

## Scoring System

At the end of a session, your final score is calculated based on levels cleared, remaining lives, and completion speed:

$$\text{Final Score} = (\text{Levels Cleared} \times 100) + (\text{Lives Left} \times 50) + \text{Time Bonus}$$

* **Level Bonus:** $100\text{ points}$ per completed level (up to $300\text{ points}$).
* **Survival Bonus:** $50\text{ points}$ per remaining life (starts with $3\text{ lives}$).
* **Time Bonus:** Awarded **only** when all 3 levels are cleared in under $300\text{ seconds}$:
  $$\text{Time Bonus} = \max(0,\; 300 - \text{Seconds Played})$$

---

## Architecture & Technical Highlights

The source file (`MazeEscape.asm`, ~1,300 lines across **33 procedures**) is organized into four modular layers:

| Layer | Responsibility | Key Procedures |
| :--- | :--- | :--- |
| **Menu Layer** | Title banner, navigation, instructions, name input, and leaderboard display | `main`, `DisplayTitle`, `MainMenu`, `ShowInstructions`, `ShowHighScore`, `AskPlayerName` |
| **Game Layer** | Main game loop, level progression, collision/exit referee, and score calculation | `PlayGame`, `StartLevel`, `NextLevel`, `CheckCollisionAndExit`, `DisplayResults`, `CalcScore` |
| **Helper Layer** | 2D-to-1D indexing, entity movement, rendering, HUD updates, and input buffer clearing | `LoadLevel`, `GetMazeCell`, `DrawMazeCell`, `MovePlayer`, `MoveEnemies`, `HandleHit`, `UpdateHUD`, `ReadInput` |
| **File Layer** | Binary serialization, sorting, and validation of `topscores.dat` | `LoadTopScores`, `SaveTopScores`, `InsertTopScore`, `ClearTopScores` |

### Key Assembly Implementation Details
* **1D-to-2D Memory Mapping:** Each maze is stored as a contiguous $585$-byte block ($39 \times 15$). Coordinates are translated to memory offsets via $(\text{row} \times 39) + \text{column}$ (`MUL`) and reversed during level scanning via `DIV` by $39$.
* **Decoupled Entity Tracking:** During level initialization (`LoadLevel`), player (`P`) and enemy (`X`) markers are extracted into separate `DWORD` coordinate variables and replaced with floor spaces (`' '`) in `currentMaze`, keeping terrain collision checks fast and non-destructive.
* **Single-Instruction Bounds Checking:** Movement validation relies on unsigned comparisons (`CMP` followed by `JAE`) against `MAZE_HEIGHT` ($15$) and `MAZE_WIDTH` ($39$), catching both negative underflow (`0FFFFFFFFh`) and upper-bound overflow simultaneously.
* **Binary File Format (`topscores.dat`):** Stored as an exact $100$-byte memory dump—$80\text{ bytes}$ for 5 null-terminated player names ($16\text{ bytes}$ per slot) followed by $20\text{ bytes}$ for 5 `DWORD` scores.

---

## Getting Started

### Prerequisites
* **OS:** Windows 10 / 11
* **IDE:** Visual Studio 2022 with the **Desktop development with C++** workload (includes `ML.exe` / MASM)
* **Library:** Kip Irvine's **Irvine32** library (typically installed at `C:\Irvine`)

### Build & Run Instructions
1. **Clone or Download the Repository:**
   ```bash
   git clone https://github.com/<your-username>/<your-repo-name>.git
   ```
   *(If downloaded as a `.zip`, extract all files into a standard folder before opening.)*
2. **Open the Solution:**
   * Launch **Visual Studio 2022** and open the `.sln` file inside the project directory.
   * Confirm that `MazeEscape.asm` appears under **Source Files** in Solution Explorer.
3. **Select 32-Bit (`x86`) Configuration:**
   * In the top toolbar, set **Solution Configurations** to `Debug` and **Solution Platforms** to `x86` *(required for 32-bit Irvine32 compatibility)*.
4. **Verify Irvine32 Paths *(if not installed at `C:\Irvine`)*:**
   * Right-click the project in Solution Explorer $\rightarrow$ **Properties**.
   * Under **Microsoft Macro Assembler $\rightarrow$ General $\rightarrow$ Include Paths**, add your `Irvine` directory.
   * Under **Linker $\rightarrow$ General $\rightarrow$ Additional Library Directories**, add your `Irvine` directory and click **OK**.
5. **Build and Launch:**
   * Press **`Ctrl + F5`** (or select **Build $\rightarrow$ Build Solution**, then **Debug $\rightarrow$ Start Without Debugging**).

---

## Repository Structure

```text
MazeEscape/
├── MazeEscape.asm          # Complete 32-bit x86 Assembly source code (33 procedures)
├── MazeEscape.sln          # Visual Studio 2022 solution file
├── MazeEscape.vcxproj      # Project build and MASM/Irvine32 linker configuration
├── topscores.dat           # Binary Top 5 leaderboard (auto-generated at runtime)
└── README.md               # Project documentation
```

> **Tip:** To reset the Top 5 High Scores table at any time, delete `topscores.dat` from the project working directory; the game will recreate it automatically on the next high score.

---

## Known Limitations

* **Midnight Timer Rollover:** Because `GetMseconds` measures milliseconds elapsed since midnight, a game session crossing `12:00 AM` will cause elapsed time subtraction to wrap around.
* **Binary Leaderboard File:** `topscores.dat` stores raw binary bytes rather than plain ASCII text and cannot be manually edited in standard text editors.

---

## Contributors & Course Info

* **Course:** EL-2003 Computer Organization and Assembly Language (COAL) Lab — Fall 2026
* **Section / Group:** BCS-3C / Group G15
* **Developers:**
  * **Khunais Baig** (`25K-0508`)
  * **Yash Raj** (`25K-0878`)

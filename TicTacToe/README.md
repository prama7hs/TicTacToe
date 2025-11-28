Tic Tac Toe (SwiftUI)

A simple and clean Tic-Tac-Toe game built using SwiftUI and MVVM-style logic separation.
Two players (X and O) take turns until one wins or the board results in a draw. The game also includes basic animations when the game ends.

✨ Features

🎮 Two-player Tic-Tac-Toe

🧠 Clean and simple game logic using ObservableObject

🧩 Win + Draw detection

🔁 Reset / restart the game anytime

🎭 Smooth animations when:

a player wins

it’s a draw

UI elements resize or fade

📱 Screenshots 
<img src="Screenshots/img1.png" width="250">
<img src="Screenshots/img2.png" width="250">
<img src="Screenshots/img3.png" width="250">


🧱 Project Structure
TicTacToe/
│
├── ContentView.swift       // UI (View Layer)
├── TicTacToeLogic.swift    // Game Logic (Model Layer)
├── Assets.xcassets
└── TicTacToeApp.swift

TicTacToeLogic

Handles:

updating the board

switching turns

detecting a win

detecting draw

resetting the game

ContentView

Displays:

Title & current player

Game grid

Win/Draw state

Reset button + animations

🧩 Core Game Logic

Board update flow:

1. Ignore invalid taps
2. Place player symbol
3. Check win
4. Check draw
5. Switch player


The game ends when:

There is a winner || It's a draw.

🛠 Requirements

Xcode 15+

Swift 5+

iOS 17+ recommended

▶️ Running the Project

Download or clone:

git clone https://github.com/yourname/TicTacToe.git


Open in Xcode:

open TicTacToe.xcodeproj


Run on simulator or a real device.

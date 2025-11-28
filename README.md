Tic Tac Toe (SwiftUI)

A simple and clean Tic-Tac-Toe game built using SwiftUI and MVVM-style logic separation.
Two players (X and O) take turns until one wins or the board results in a draw. The game also includes basic animations when the game ends.

✨ Features

🎮 Two-player Tic-Tac-Toe

🧠 Clean and simple game logic using ObservableObject

🧩 Win + Draw detection

🔁 Reset / restart the game anytime

🎭 Smooth animations


🧩 Core Game Logic

Board update flow:

1. Ignore invalid taps
2. Place player symbol
3. Check win
4. Check draw
5. Switch player


The game ends when:

There is a winner || It's a draw.


📱 Screenshots 

<img src="TicTacToe/Screenshots/img1.png" width="150">
<img src="TicTacToe/Screenshots/img2.png" width="150">
<img src="TicTacToe/Screenshots/img3.png" width="150">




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

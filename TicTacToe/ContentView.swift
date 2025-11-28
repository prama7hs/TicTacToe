//
//  ContentView.swift
//  TicTacToe
//
//  Created by Pramath S on 28/11/25.
//

import SwiftUI

struct ContentView: View {
    
   private var gameOver : Bool {
       GameModel.winner != nil || GameModel.draw
    }
    private var curPlayer : String { return
        GameModel.currentPlayer == .X ? "Player 1 (X)" : "Player 2 (O)"
    }
    let cols = Array(repeating: GridItem(.flexible()) , count: 3)
    @ObservedObject var GameModel = TicTacToeLogic()
    var body: some View {
        ZStack{
            Color(red: 0.5, green: 0.6, blue: 0.9).ignoresSafeArea()
            VStack{
                topContent
                Spacer()
                gameContent.opacity(gameOver ? 0.5 : 1)
                Spacer()
                resetButton.scaleEffect(gameOver ? 1.5 : 1)
            }.animation(.spring(response: 0.5, dampingFraction: 0.7), value: gameOver)

        }
    }
    
}
extension ContentView {
    var topContent : some View {
        VStack {
            Text("TicTacToe")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundStyle(.white)
            
            if !gameOver{
                
                Text(" \(Text(curPlayer).font(.system(size: 17,weight: .semibold)))'s turn")
                    .foregroundStyle(.white)
                
            }
            if gameOver {
                VStack {
                    if GameModel.draw {
                        Text("Its a Draw.")
                    } else {
                        Text("\(curPlayer) Won the Game!")
                    }
                }
                .font(.system(size: 22, weight: .bold))
                .foregroundStyle(.white)
                .transition(.scale.combined(with: .opacity))
            }
            
        }
    }
}
extension ContentView{
    var gameContent : some View {
        LazyVGrid(columns: cols){
            ForEach(0..<9){i in
                Button(action: {
                    GameModel.boardUpdate(i: i)
                }, label: {
                    Text(GameModel.labelUpdate(i: i))
                        .font(.system(size: 40,weight : .bold))
                        .frame(width: 100, height : 100)
                        .background(.thinMaterial)
                }
                )
            }
        }
    }
}
extension ContentView {
    var resetButton : some View {
        Button(action : {
            GameModel.resetGame()
        } , label: {
            Text("Reset")
                .font(.callout)
                .fontWeight(.bold)
                .foregroundStyle(.white)
                .frame(width : 100, height : 50)
                .background(.ultraThinMaterial)
                .clipShape(.capsule)
        })
    }
}
#Preview {
    ContentView()
}

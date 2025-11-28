//
//  GameLogic.swift
//  TicTacToe
//
//  Created by Pramath S on 28/11/25.
//
import Foundation
enum Player {
    case X,O
}
class TicTacToeLogic : ObservableObject {
    @Published var currentPlayer : Player = .X
    @Published var board : [Player?] = Array(repeating: nil, count: 9)
    @Published var winner : Player? = nil
    @Published var draw : Bool = false
    func boardUpdate(i : Int){
        guard board[i] == nil && winner == nil && !draw else{
            return
        }
        board[i] = currentPlayer
        if win(){
            winner = currentPlayer
            return}
        if isDraw(){
            draw = true
            return
        }
        currentPlayer = currentPlayer == .X ? .O : .X
    
    }
    func labelUpdate(i : Int)->String{
        if let player = board[i] {
            return player == .X ? "X" : "O"
            
        }
        return ""
    }
    func resetGame(){
        board = Array(repeating: nil, count: 9)
        currentPlayer = .X
        winner = nil
        draw = false
    }
    func win()->Bool {
        if (board[0]==currentPlayer && board[4]==currentPlayer && board[8]==currentPlayer) || (board[2]==currentPlayer && board[4]==currentPlayer && board[6]==currentPlayer){
            return true
        }
        for i in 0..<3{
            if board[i] == currentPlayer && board[i+3]==currentPlayer && board[i+6]==currentPlayer {
                return true
            }
        }
        for i in stride(from: 0, to: 9, by: 3){
            if board[i] == currentPlayer && board[i+1] == currentPlayer && board[i+2] == currentPlayer {
                return true
            }
        }
        return false
    }
    func isDraw()->Bool {
        board.allSatisfy{$0 != nil}
    }
}

import SwiftUI

final class GameViewModel: ObservableObject {
    enum Player: String {
        case x = "X"
        case o = "O"

        var next: Player {
            self == .x ? .o : .x
        }
    }

    @Published private(set) var board: [Player?] = Array(repeating: nil, count: 9)
    @Published private(set) var currentPlayer: Player = .x
    @Published private(set) var winner: Player?
    @Published private(set) var isDraw = false

    func makeMove(at index: Int) {
        guard index >= 0, index < board.count else { return }
        guard board[index] == nil, winner == nil, !isDraw else { return }

        board[index] = currentPlayer
        if let winningPlayer = checkWinner() {
            winner = winningPlayer
        } else if !board.contains(where: { $0 == nil }) {
            isDraw = true
        } else {
            currentPlayer = currentPlayer.next
        }
    }

    func reset() {
        board = Array(repeating: nil, count: 9)
        currentPlayer = .x
        winner = nil
        isDraw = false
    }

    private func checkWinner() -> Player? {
        let winningCombos: [[Int]] = [
            [0, 1, 2], [3, 4, 5], [6, 7, 8],
            [0, 3, 6], [1, 4, 7], [2, 5, 8],
            [0, 4, 8], [2, 4, 6]
        ]

        for combo in winningCombos {
            let players = combo.compactMap { board[$0] }
            if players.count == 3, Set(players).count == 1 {
                return players[0]
            }
        }
        return nil
    }
}

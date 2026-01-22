import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = GameViewModel()

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: 3)

    var body: some View {
        VStack(spacing: 24) {
            VStack(spacing: 8) {
                Text("Tic Tac Toe")
                    .font(.largeTitle.weight(.bold))
                Text(statusText)
                    .font(.headline)
                    .foregroundStyle(.secondary)
            }

            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(0..<9, id: \.self) { index in
                    Button {
                        viewModel.makeMove(at: index)
                    } label: {
                        ZStack {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(UIColor.secondarySystemBackground))
                                .frame(height: 90)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color(UIColor.separator), lineWidth: 1)
                                )
                            Text(viewModel.board[index]?.rawValue ?? "")
                                .font(.system(size: 40, weight: .bold))
                                .foregroundStyle(viewModel.board[index] == .x ? .blue : .orange)
                        }
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Square \(index + 1)")
                }
            }

            Button("New Game") {
                viewModel.reset()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }

    private var statusText: String {
        if let winner = viewModel.winner {
            return "Player \(winner.rawValue) wins!"
        }
        if viewModel.isDraw {
            return "It's a draw!"
        }
        return "Player \(viewModel.currentPlayer.rawValue)'s turn"
    }
}

#Preview {
    ContentView()
}

//
//  LightItUpView.swift
//  Tap-Frency
//
//  Created by Kasun Rashmika on 2026-12-05.
//

import SwiftUI
import Combine



struct GameCard: Identifiable {
    let id: Int
    var isLit: Bool = false
    var flashState: FlashState = .none

    enum FlashState {
        case none, correct, wrong
    }
}

struct LightItUpView: View {

    // MARK: - Phase
    private enum Phase { case idle, playing, over }
    @State private var phase: Phase = .idle

    // MARK: - Game state
    @State private var cards: [GameCard] = []
    @State private var score = 0
    @State private var lives = 3
    @State private var timeRemaining = 60
    @State private var currentLevel: Level = .l1

    // MARK: - Lighting cycle
    @State private var lightGeneration = 0

    // MARK: - Persistence
    @AppStorage("highScoreLightItUp") private var highScore = 0

    // MARK: - Round timer
    private let roundTimer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        VStack(spacing: 20) {

            headerBar

            Spacer(minLength: 0)

            if phase == .over {
                gameOverPanel
            } else {
                grid
            }

            Spacer(minLength: 0)

            footer
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            RadialGradient(
                colors: [
                    Color(red: 0.08, green: 0.10, blue: 0.22),
                    Color(red: 0.02, green: 0.02, blue: 0.06)
                ],
                center: .center,
                startRadius: 40,
                endRadius: 500
            ).ignoresSafeArea()
        )
        .navigationTitle("Light It Up")
        .navigationBarTitleDisplayMode(.inline)
        .onReceive(roundTimer) { _ in
            tickRound()
        }
        .onAppear {
            resetCards()
        }
    }

    // MARK: - Header
    private var headerBar: some View {
        HStack(spacing: 8) {
            statPill(label: "SCORE", value: "\(score)")
            statPill(label: "LEVEL", value: currentLevel.label)
            statPill(label: "LIVES", value: "\(lives)")
            statPill(label: "TIME", value: "\(timeRemaining)")
        }
    }

    private func statPill(label: String, value: String) -> some View {
        VStack(spacing: 2) {
            Text(value)
                .font(.system(size: 18, weight: .heavy))
                .foregroundStyle(.white)
            Text(label)
                .font(.system(size: 9, weight: .bold))
                .tracking(1)
                .foregroundStyle(.white.opacity(0.5))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 10))
    }

    // MARK: - Grid
    private var grid: some View {
        LazyVGrid(
            columns: Array(
                repeating: GridItem(.flexible(), spacing: 12),
                count: currentLevel.columns
            ),
            spacing: 12
        ) {
            ForEach(cards) { card in
                cardView(card)
            }
        }
        .padding(.horizontal)
        .overlay {
            if phase == .idle {
                Text("tap any card to start")
                    .font(.headline)
                    .foregroundStyle(.white.opacity(0.8))
                    .padding()
                    .background(.ultraThinMaterial, in: Capsule())
            }
        }
    }

    private func cardView(_ card: GameCard) -> some View {
        RoundedRectangle(cornerRadius: 16)
            .fill(card.isLit ? currentLevel.glowColor : Color.white.opacity(0.1))
            .aspectRatio(1, contentMode: .fit)
            .overlay {
                if card.flashState != .none {
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(
                            card.flashState == .correct ? .green : .red,
                            lineWidth: 4
                        )
                }
            }
            .shadow(
                color: card.isLit ? currentLevel.glowColor.opacity(0.7) : .clear,
                radius: 16
            )
            .scaleEffect(card.isLit ? 1.08 : 1.0)
            .animation(.easeInOut(duration: 0.15), value: card.isLit)
            .contentShape(Rectangle())
            .onTapGesture {
                handleCardTap(card.id)
            }
    }

    // MARK: - Footer
    private var footer: some View {
        Group {
            if phase == .playing {
                Text("Tap the lit card!")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.6))
            } else if phase == .idle {
                Text("Ready?")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.6))
            }
        }
    }

    // MARK: - Game over panel
    private var gameOverPanel: some View {
        VStack(spacing: 20) {
            Text("Round Over")
                .font(.system(size: 36, weight: .heavy))
                .foregroundStyle(.white)

            Text("Final Score: \(score)")
                .font(.title2)
                .foregroundStyle(.white)

            Text("Best: \(highScore)")
                .font(.title3)
                .foregroundStyle(.yellow)

            Button("Play Again") {
                restartGame()
            }
            .font(.title2).bold()
            .foregroundStyle(.white)
            .padding()
            .background(.green)
            .clipShape(RoundedRectangle(cornerRadius: 15))
        }
    }

    // MARK: - Stubs
    private func resetCards() {
        cards = (0..<currentLevel.cardCount).map { GameCard(id: $0) }
    }
    private func tickRound() { }
    private func handleCardTap(_ id: Int) { }
    private func restartGame() { }
}

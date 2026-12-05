//
//  HomeView.swift
//  Tap-Frency
//
//  Created by Kasun Rashmika on 2026-12-05.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {

                Text("TAP FRENZY")
                    .font(.system(size: 44, weight: .heavy))
                    .foregroundStyle(.white)
                    .padding(.top, 40)

                Text("Choose your mode")
                    .font(.headline)
                    .foregroundStyle(.white.opacity(0.6))
                    .padding(.bottom, 20)

                NavigationLink {
                    TapFrenzyView()
                } label: {
                    ModeCard(
                        title: "Tap Frenzy",
                        subtitle: "Score as many taps as you can in 10s",
                        color: .blue
                    )
                }

                NavigationLink {
                    LightItUpView()
                } label: {
                    ModeCard(
                        title: "Light It Up",
                        subtitle: "Tap the lit card before it goes dark",
                        color: .cyan
                    )
                }

                Spacer()
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(
                RadialGradient(
                    colors: [
                        Color(red: 0.10, green: 0.12, blue: 0.30),
                        Color(red: 0.02, green: 0.02, blue: 0.08)
                    ],
                    center: .center,
                    startRadius: 40,
                    endRadius: 500
                ).ignoresSafeArea()
            )
        }
    }
}

private struct ModeCard: View {
    let title: String
    let subtitle: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(.white)
            Text(subtitle)
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.7))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(color.opacity(0.25), in: RoundedRectangle(cornerRadius: 20))
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(color.opacity(0.6), lineWidth: 1.5)
        )
    }
}

#Preview {
    HomeView()
}

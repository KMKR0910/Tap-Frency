//
//  Level.swift
//  Tap-Frency
//
//  Created by Kasun Rashmika on 2026-12-05.
//
import SwiftUI

enum Level: Int, CaseIterable {
    case l1 = 1, l2, l3, l4

    var cardCount: Int {
        switch self {
        case .l1: return 3
        case .l2: return 4
        case .l3: return 6
        case .l4: return 9
        }
    }

    var columns: Int {
        switch self {
        case .l1: return 3   // 3 in a row
        case .l2: return 2   // 2×2
        case .l3: return 3   // 3×2
        case .l4: return 3   // 3×3
        }
    }

    var litWindow: Double {
        switch self {
        case .l1: return 1.5
        case .l2: return 1.2
        case .l3: return 1.0
        case .l4: return 0.8
        }
    }

    var glowColor: Color {
        switch self {
        case .l1: return .cyan
        case .l2: return .green
        case .l3: return .orange
        case .l4: return .pink
        }
    }

    var label: String { "L\(rawValue)" }
}

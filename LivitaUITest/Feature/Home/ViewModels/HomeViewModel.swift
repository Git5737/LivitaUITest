//
//  HomeViewModel.swift
//  LivitaUITest
//
//  Created by mac on 15.06.2026.
//

import Foundation
import Combine

struct ToolCard: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let imageName: String
}

@MainActor
final class HomeViewModel: ObservableObject {
    @Published var tools: [ToolCard] = []
    
    init() {
        loadMockData()
    }
    
    private func loadMockData() {
        self.tools = [
            ToolCard(
                title: "Redesign",
                subtitle: "Refresh your space with a new\ninterior look",
                imageName: "roomRedesign"
            ),
            ToolCard(
                title: "Sketch to Render",
                subtitle: "Refresh your space with a new\ninterior look",
                imageName: "roomSketch"
            ),
            ToolCard(
                title: "Sketch to Render",
                subtitle: "Refresh your space with a new\ninterior look",
                imageName: "roomSome"
            )
        ]
    }
}

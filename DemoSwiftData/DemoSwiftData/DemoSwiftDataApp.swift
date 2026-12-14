//
//  DemoSwiftDataApp.swift
//  DemoSwiftData
//
//  Created by Apprenant 88 on 30/11/2026.
//

import SwiftUI
import SwiftData

@main
struct DemoSwiftDataApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        // Injecte le conteneur et rend le modelContext disponible dans les vues enfants
        .modelContainer(for: UserModel.self)

        // Si modèles :
        // .modelContainer(for: [UserModel.self, OrderModel.self])
    }
}

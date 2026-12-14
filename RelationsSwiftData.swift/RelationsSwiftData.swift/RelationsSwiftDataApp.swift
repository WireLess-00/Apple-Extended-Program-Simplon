//
// RelationsSwiftDataApp.swift
//  RelationsSwiftData.swift
//
//  Created by Apprenant 102 on 03/12/2026.
//

import SwiftUI
import SwiftData // Nécessaire pour attacher .modelContainer aux modèles @Model

@main
struct RelationsSwiftData_swiftApp: App {
    var body: some Scene {
        WindowGroup {
            // Appelle bien la View définie dans RelationsSwiftData.swift
            RelationsSwiftData()
        }
        // Enregistre tous les modèles @Model de démo dans le conteneur SwiftData
        .modelContainer(for: [
            PlayerProfileDemo.self,
            PlayerStatsDemo.self,
            AppUserDemo.self,
            AppNotificationDemo.self,
            GamerDemo.self,
            VideoGameDemo.self
        ])
    }
}

//
//  RelationsSwiftData.swift
//  RelationsSwiftData.swift
//
//  Created by Apprenant 102 on 03/12/2026.
//

import SwiftUI
import SwiftData

/*
 COURS : LES RELATIONS ENTRE MODÈLES DE DONNÉES EN SWIFTDATA

 Quand on construit une application en SwiftUI avec SwiftData, les données sont
 découpées en plusieurs classes marquées @Model. Plutôt que de tout mettre
 dans un seul modèle énorme, on relie les modèles entre eux.

 Les 4 types de relations :
 - One-to-One (1:1)   : un élément A est lié à un seul élément B
 - One-to-Many (1:N)  : un élément A possède plusieurs éléments B
 - Many-to-One (N:1)  : plusieurs éléments B pointent vers un seul élément A
 - Many-to-Many (N:N) : plusieurs éléments A sont liés à plusieurs éléments B

ONE-TO-ONE (1:1) — Un pour un
 Un objet A est lié à un seul objet B, et inversement.
 - Utile pour séparer un bloc précis (ex. : un profil joueur et sa fiche de stats).
 - Astuce : avec un optionnel (?), pense à vérifier avec "if let" ou "??"
   avant d'utiliser la valeur.

ONE-TO-MANY (1:N) & MANY-TO-ONE (N:1) — Un pour plusieurs / Plusieurs pour un
 C'est la relation la plus courante :
 - One-to-Many (1:N) : du "parent" vers ses "enfants" -> un tableau [Enfant] = []
 - Many-to-One (N:1) : de l'"enfant" vers son "parent" -> une propriété Parent?

 Exemple : un utilisateur (AppUser) peut avoir plusieurs notifications
 ([AppNotification]), et chaque notification appartient à un seul utilisateur.

MANY-TO-MANY (N:N) — Plusieurs pour plusieurs
 Plusieurs éléments A peuvent être liés à plusieurs éléments B, et inversement.
 Exemple concret : un joueur (Gamer) peut avoir plusieurs jeux ([VideoGame]),
 et un jeu peut être joué par plusieurs joueurs ([Gamer]).

 En SwiftData, chaque modèle garde un tableau vers l'autre modèle.

 - 1:1 : propriété optionnelle (?) de chaque côté
 - 1:N : tableau [ChildModel] = [] sur le parent
 - N:1 : propriété ParentModel? sur l'enfant
 - N:N : tableau [B] = [] dans A, et tableau [A] = [] dans B
 */

// Exemple One-to-One (1:1)

@Model
final class PlayerProfileDemo {
    var pseudo: String
    // Relation 1:1 : un profil a une fiche de statistiques (optionnelle au départ)
    var stats: PlayerStatsDemo?

    init(pseudo: String, stats: PlayerStatsDemo? = nil) {
        self.pseudo = pseudo
        self.stats = stats
    }
}

@Model
final class PlayerStatsDemo {
    var wins: Int
    var hoursPlayed: Double
    // Côté inverse de la relation 1:1 : pointe vers le profil propriétaire
    var player: PlayerProfileDemo?

    init(wins: Int = 0, hoursPlayed: Double = 0, player: PlayerProfileDemo? = nil) {
        self.wins = wins
        self.hoursPlayed = hoursPlayed
        self.player = player
    }
}

// Exemple One-to-Many (1:N) et Many-to-One (N:1)

@Model
final class AppUserDemo {
    var username: String
    // One-to-Many (1:N) : un utilisateur peut recevoir plusieurs notifications
    // = [] initialise un tableau vide par défaut pour simplifier la création
    var notifications: [AppNotificationDemo] = []

    init(username: String, notifications: [AppNotificationDemo] = []) {
        self.username = username
        self.notifications = notifications
    }
}

@Model
final class AppNotificationDemo {
    var message: String
    var isRead: Bool
    // Many-to-One (N:1) : plusieurs notifications pointent vers un même AppUserDemo
    // Optionnel (?) car une notification peut ne pas encore être rattachée à un utilisateur
    var owner: AppUserDemo?

    init(message: String, isRead: Bool = false, owner: AppUserDemo? = nil) {
        self.message = message
        self.isRead = isRead
        self.owner = owner
    }
}

// Exemple Many-to-Many (N:N)

@Model
final class GamerDemo {
    var name: String
    // Many-to-Many (N:N) : un joueur possède plusieurs jeux
    var games: [VideoGameDemo] = []

    init(name: String, games: [VideoGameDemo] = []) {
        self.name = name
        self.games = games
    }
}

@Model
final class VideoGameDemo {
    var title: String
    // Many-to-Many (N:N) : un jeu est relié à plusieurs joueurs
    var players: [GamerDemo] = []

    init(title: String, players: [GamerDemo] = []) {
        self.title = title
        self.players = players
    }
}

// Exemple complet

func demoRelationsSwiftData() {
    // 1:1 — Création d'un profil et de ses statistiques
    let profile = PlayerProfileDemo(pseudo: "WireLess")
    let stats = PlayerStatsDemo(wins: 12, hoursPlayed: 34.5, player: profile)
    profile.stats = stats

    // 1:N / N:1 — Un utilisateur avec plusieurs notifications
    let user = AppUserDemo(username: "Marjorie")
    let notif1 = AppNotificationDemo(message: "Nouvelle demande de coéquipier", owner: user)
    let notif2 = AppNotificationDemo(message: "Session coop ce soir", owner: user)
    user.notifications.append(notif1)
    user.notifications.append(notif2)

    // Vérifie si le tableau n'est pas vide (pratique pour afficher une pastille)
    let hasNotifications = !user.notifications.isEmpty
    print("A des notifications : \(hasNotifications)")

    // Déballage sécurisé avec "if let" car owner est optionnel (AppUserDemo?)
    if let ownerName = notif1.owner?.username {
        print("Propriétaire de la notification : \(ownerName)")
    }

    // N:N — Joueurs et jeux liés dans les deux sens
    let zelda = VideoGameDemo(title: "Zelda")
    let hades = VideoGameDemo(title: "Hades")
    let alice = GamerDemo(name: "Alice")
    let leo = GamerDemo(name: "Léo")

    alice.games = [zelda, hades]
    leo.games = [zelda]

    print("Jeux d'Alice : \(alice.games.count)")
    print("Joueurs sur Zelda : \(zelda.players.count)")
}

// Vue SwiftUI appelée par RelationsSwiftDataApp

struct RelationsSwiftData: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Relations SwiftData")
                .font(.title)
                .fontWeight(.bold)

            Text("1:1 • 1:N • N:1 • N:N")
                .foregroundStyle(.secondary)

            Button("Lancer le test dans la console") {
                // Exécute la fonction de démonstration quand on appuie sur le bouton
                demoRelationsSwiftData()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .onAppear {
            // Lance aussi une première fois à l'apparition de la vue
            demoRelationsSwiftData()
        }
    }
}

#Preview {
    RelationsSwiftData()
}

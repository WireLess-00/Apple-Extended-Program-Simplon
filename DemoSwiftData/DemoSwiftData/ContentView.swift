//
//  ContentView.swift
//  DemoSwiftData
//
//  Created by Apprenant 88 on 30/11/2026.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    // 1. CONTEXTE SWIFTDATA (zone de travail pour insert / delete / save)
    // Récupéré automatiquement depuis l'environnement grâce à .modelContainer(...)
    @Environment(\.modelContext) private var dbContext

    // 2. READ + TRI AVEC @Query
    // Récupère tous les UserModel et met à jour la vue automatiquement
    // dès qu'un objet est créé, modifié ou supprimé.
    @Query(sort: [
        SortDescriptor(\UserModel.lastname, order: .forward),
        SortDescriptor(\UserModel.firstname, order: .forward)
    ]) private var users: [UserModel]

    // 3. ÉTATS LOCAUX DU FORMULAIRE D'AJOUT (CREATE)
    @State private var fName = ""
    @State private var lName = ""
    @State private var ageStr = ""

    // 4. ÉTAT POUR LA MODIFICATION (UPDATE)
    // Contient l'utilisateur en cours d'édition ; dès qu'il n'est plus nil,
    // la feuille d'édition (.sheet) s'ouvre.
    @State private var userToEdit: UserModel?

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                // CREATE : Formulaire d'ajout
                VStack(spacing: 8) {
                    Text("Nouvel utilisateur")
                        .font(.headline)

                    TextField("Prénom", text: $fName)
                    TextField("Nom", text: $lName)
                    TextField("Âge", text: $ageStr)
                        .keyboardType(.numberPad)

                    Button("Ajouter") {
                        createUser()
                    }
                    .buttonStyle(.borderedProminent)
                }
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)

                // READ + UPDATE + DELETE : Liste des utilisateurs
                List {
                    ForEach(users) { user in
                        HStack {
                            // READ : affichage des données de l'objet
                            VStack(alignment: .leading, spacing: 4) {
                                Text("\(user.firstname) \(user.lastname)")
                                    .font(.headline)
                                Text("\(user.age) ans")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }

                            Spacer()

                            // Bascule l'état favori
                            Button {
                                toggleFavorite(user)
                            } label: {
                                Image(systemName: user.isFavorite ? "star.fill" : "star")
                                    .foregroundStyle(user.isFavorite ? .yellow : .gray)
                            }
                            .buttonStyle(.plain)

                            // UPDATE : ouvre l'écran de modification pour cet utilisateur
                            Button {
                                userToEdit = user
                            } label: {
                                Image(systemName: "pencil")
                            }
                            .buttonStyle(.plain)

                            // DELETE : supprime cet utilisateur précis
                            Button(role: .destructive) {
                                deleteUser(user)
                            } label: {
                                Image(systemName: "trash")
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    // Delete par glissement
                    .onDelete(perform: deleteUsersAtOffsets)
                }
            }
            .navigationTitle("Users")
            // Affiche la vue de modification quand userToEdit est sélectionné
            .sheet(item: $userToEdit) { user in
                EditUserSheet(user: user)
            }
        }
    }

    // CREATE
    private func createUser() {
        // Nettoie les espaces inutiles au début et à la fin
        let cleanFirst = fName.trimmingCharacters(in: .whitespaces)
        let cleanLast = lName.trimmingCharacters(in: .whitespaces)

        // Vérifie que les champs texte ne sont pas vides et que l'âge est un entier > 0
        guard !cleanFirst.isEmpty,
              !cleanLast.isEmpty,
              let age = Int(ageStr),
              age > 0 else {
            ageStr = ""
            return
        }

        // Crée l'instance du modèle puis l'insère dans le ModelContext
        let newUser = UserModel(firstname: cleanFirst, lastname: cleanLast, age: age)
        dbContext.insert(newUser)

        // Réinitialise le formulaire après l'ajout
        fName = ""
        lName = ""
        ageStr = ""
    }

    // UPDATE (rapide)
    private func toggleFavorite(_ user: UserModel) {
        // Modifier directement la propriété d'un objet @Model suffit :
        // SwiftData détecte le changement et gère la persistance.
        user.isFavorite.toggle()
    }

    // DELETE (un élément précis)
    private func deleteUser(_ user: UserModel) {
        dbContext.delete(user)
    }

    // DELETE (depuis .onDelete avec IndexSet)
    private func deleteUsersAtOffsets(_ offsets: IndexSet) {
        for index in offsets {
            let user = users[index]
            dbContext.delete(user)
        }
    }
}

#Preview {
    ContentView()
        // Base temporaire en mémoire pour tester dans la Preview sans polluer les vraies données
        .modelContainer(for: UserModel.self)
}

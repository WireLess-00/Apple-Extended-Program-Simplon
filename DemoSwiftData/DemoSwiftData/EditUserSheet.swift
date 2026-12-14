//
//  EditUserSheet.swift
//  DemoSwiftData
//
//  Created by Apprenant 102 on 02/12/2026.
//

import SwiftUI
import SwiftData

struct EditUserSheet: View {
    // Récupère l'action "dismiss" dans l'environnement SwiftUI pour fermer la feuille modale.
    @Environment(\.dismiss) private var dismiss

    // @Bindable permet de créer des bindings ($user.propriete) vers une classe @Model.
    // Comme 'user' est une classe gérée par SwiftData, toute modification de ses propriétés est automatiquement suivie par le ModelContext et sauvegardée.
    @Bindable var user: UserModel

    // État local temporaire sous forme de String car TextField attend un Binding<String>,
    // alors que user.age est un Int.
    @State private var ageText: String

    // Initialiseur personnalisé pour pré-remplir 'ageText' avec l'âge actuel de 'user'.
    init(user: UserModel) {
        // Stocke la référence de l'utilisateur à modifier.
        self.user = user
        // Initialise la propriété sous-jacente (_ageText) d'un @State avec la valeur String de l'âge.
        _ageText = State(initialValue: String(user.age))
    }

    var body: some View {
        NavigationStack {
            // Form organise visuellement les champs de saisie dans un style de formulaire iOS.
            Form {
                TextField("Prénom", text: $user.firstname)
                TextField("Nom", text: $user.lastname)
                TextField("Âge", text: $ageText)
                    .keyboardType(.numberPad)
                // Lie un interrupteur (Toggle) directement au booléen isFavorite de l'utilisateur.
                Toggle("Favori", isOn: $user.isFavorite)
            }
            .navigationTitle("Modifier")
            .toolbar {
                // Place le bouton dans la zone prévue pour l'action de confirmation (ex. coin supérieur droit).
                ToolbarItem(placement: .confirmationAction) {
                    Button("Enregistrer") {
                        // Convertit ageText en Int et vérifie que l'âge est strictement positif.
                        // Si la conversion échoue, on garde l'ancien âge
                        if let newAge = Int(ageText), newAge > 0 {
                            user.age = newAge
                        }
                        // Ferme la feuille d'édition et revient à ContentView.
                        dismiss()
                    }
                }
            }
        }
    }
}

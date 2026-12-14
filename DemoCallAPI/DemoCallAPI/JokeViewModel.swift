//
//  JokeViewModel.swift
//  DemoCallAPI
//
//  Created by Apprenant 88 on 04/12/2026.
//

import Foundation

// @Observable permet à SwiftUI d'observer les propriétés de cette classe et de mettre la vue à jour
// quand jokeDTO (ou errorMessage) change.
// "final" empêche l'héritage de cette classe (bonne pratique quand on n'en a pas besoin).
@Observable
final class JokeViewModel {
    var errorMessage: String? = nil

    // Optionnel car au démarrage (avant le 1er appel réseau), on n'a pas encore reçu de blague.
    var jokeDTO: JokeDTO? = nil

    // Méthode synchrone pratique pour lancer la fonction asynchrone depuis un endroit classique (ex. un bouton).
    func callFetchJoke() {
        // Ici on est sur le Main Thread (fil principal, celui de l'UI).
        Task {
            // À l'intérieur d'une Task, le travail asynchrone s'exécute sans bloquer l'interface utilisateur.
            await fetchJoke()
        }
        // Retour immédiat sur le Main Thread pendant que la Task travaille en arrière-plan.
    }

    // "async" signifie que cette fonction peut se mettre en pause ("await") pendant l'attente réseau
    // sans figer l'écran, puis reprendre quand la réponse arrive.
    func fetchJoke() async {
        // do / catch sert à intercepter les erreurs possibles (URL invalide, réseau coupé, HTTP != 200, JSON différent).
        do {
            // érifie que la chaîne de caractères est bien une URL valide.
            guard let url = URL(string: "https://api.chucknorris.io/jokes/random?category=dev") else {
                throw URLError(.badURL)
            }

            // Lance la requête HTTP GET de façon asynchrone ("try await").
            // Retourne :
            // - data : les octets bruts reçus du serveur
            // - response : les métadonnées de la réponse (en-têtes, code statut HTTP...)
            let (data, response) = try await URLSession.shared.data(from: url)

            // Vérifie que la réponse est bien une réponse HTTP et que le statut vaut 200 ("OK").
            guard let httpResponse = response as? HTTPURLResponse,
                  httpResponse.statusCode == 200
            else {
                throw URLError(.badServerResponse)
            }

            // Décode les données JSON ("data") vers notre structure JokeDTO.
            // Met à jour jokeDTO -> SwiftUI rafraîchit automatiquement le texte affiché.
            self.jokeDTO = try JSONDecoder().decode(JokeDTO.self, from: data)
        } catch {
            // Si une étape au-dessus lance une erreur ("throw" ou "try"), on arrive ici au lieu de crasher.
            self.errorMessage = "Erreur : \(error.localizedDescription)"
        }
    }
}

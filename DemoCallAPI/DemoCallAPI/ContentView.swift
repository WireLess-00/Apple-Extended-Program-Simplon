//
//  ContentView.swift
//  DemoCallAPI
//
//  Created by Apprenant 88 on 04/12/2026.
//

import SwiftUI

// Point de terminaison (endpoint) de l'API utilisée :
// "https://api.chucknorris.io/jokes/random?category=dev"

struct ContentView: View {
    // @State garde l'instance du ViewModel en vie tant que ContentView existe.
    @State private var vm = JokeViewModel()

    var body: some View {
        ZStack {
            Color.pink.opacity(0.8)
                .ignoresSafeArea()

            VStack {
                // Affiche la blague reçue, ou une chaîne vide "" tant que jokeDTO est nil.
                Text(vm.jokeDTO?.value ?? "")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .frame(height: 320)

                // Bouton pour demander une nouvelle blague à l'API.
                Button("Next joke") {
                    // Appelle la méthode qui lance une Task en arrière-plan
                    vm.callFetchJoke()

                    /*
                    // Alternative équivalente directement dans l'action du bouton :
                    Task {
                        await vm.fetchJoke()
                    }
                    */
                }
                .padding()
                .foregroundStyle(.white)
                .bold()
                .background(.purple)
                .cornerRadius(16)
                .shadow(radius: 8)
                .padding(.top)
            }
            .padding()
        }
        // .task est idéal en SwiftUI pour lancer un appel réseau dès que la vue apparaît à l'écran.
        // Si l'utilisateur quitte la vue avant la fin, SwiftUI annule automatiquement la Task.
        .task {
            // Appel automatique au chargement de la page pour avoir une première blague tout de suite
            await vm.fetchJoke()
        }
    }
}

#Preview {
    ContentView()
}

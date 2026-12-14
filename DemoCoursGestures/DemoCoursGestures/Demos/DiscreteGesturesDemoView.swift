import SwiftUI

// GESTES DISCRETS = gestes ponctuels qui se déclenchent à un instant précis (tap, double-tap, appui long).
struct DiscreteGesturesDemoView: View {
    // Compteurs pour chaque type de geste reconnu.
    @State private var tapCount = 0
    @State private var doubleTapCount = 0
    @State private var longPressCount = 0

    // Passe à true tant que le doigt reste appuyé (permet un retour visuel immédiat).
    @State private var isPressing = false

    var body: some View {
        VStack(spacing: 24) {
            ZStack {
                RoundedRectangle(cornerRadius: 24)
                    // Change de couleur si maintient l'appui
                    .fill(isPressing ? Color.purple.gradient : Color.pink.gradient)
                    .shadow(color: .pink.opacity(0.3), radius: 14, y: 8)

                VStack(spacing: 12) {
                    Image(systemName: isPressing ? "hand.point.up.left.and.text.fill" : "hand.tap.fill")
                        .font(.system(size: 64))
                        .foregroundStyle(.white)

                    Text(isPressing ? "Maintien en cours…" : "Tap, Double-tap \nou Appui long")
                        .font(.headline)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.white)
                }
                .padding()
            }
            .frame(width: 280, height: 220)
            // Réduit légèrement la carte quand on appuie
            .scaleEffect(isPressing ? 0.94 : 1.0)
            .animation(.spring(response: 0.25, dampingFraction: 0.65), value: isPressing)

            // Toujours mettre le double-tap avant le simple tap
            // Sinon le simple tap capte le premier clic et bloque le double-tap
            .onTapGesture(count: 2) {
                doubleTapCount += 1
            }
            .onTapGesture(count: 1) {
                tapCount += 1
            }
            // Déclenché après 2 secondes d'appui continu.
            // onPressingChanged s'exécute dès que le doigt touche l'écran (true) puis quand il relâche (false).
            .onLongPressGesture(minimumDuration: 2) {
                longPressCount += 1
            } onPressingChanged: { pressing in
                isPressing = pressing
            }

            // Affichage des 3 compteurs côte à côte
            HStack(spacing: 12) {
                counterPill(title: "Simple tap", count: tapCount, color: .blue)
                counterPill(title: "Double-tap", count: doubleTapCount, color: .pink)
                counterPill(title: "Appui long", count: longPressCount, color: .purple)
            }

            // Bouton pour tout remettre à 0
            Button("Réinitialiser", systemImage: "arrow.counterclockwise") {
                tapCount = 0
                doubleTapCount = 0
                longPressCount = 0
            }
            .buttonStyle(.bordered)
        }
        .padding()
        .navigationTitle("Gestes discrets")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func counterPill(title: String, count: Int, color: Color) -> some View {
        VStack(spacing: 4) {
            Text("\(count)")
                .font(.title2.bold().monospacedDigit())
                .foregroundStyle(color)
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 10)
        .background(color.opacity(0.1), in: RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    NavigationStack {
        DiscreteGesturesDemoView()
    }
}

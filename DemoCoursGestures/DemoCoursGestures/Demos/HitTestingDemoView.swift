import SwiftUI

// HIT TESTING = SwiftUI détermine quelle zone de l'écran reçoit le toucher du doigt
struct HitTestingDemoView: View {
    @State private var buttonHits = 0
    @State private var tapHits = 0
    @State private var withoutShapeHits = 0
    @State private var withShapeHits = 0

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {

                // Différence entre un vrai Button et un simple .onTapGesture
                VStack(alignment: .leading, spacing: 12) {
                    Text("1. Button vs .onTapGesture")
                        .font(.headline)

                    HStack(spacing: 12) {
                        // VRAI BUTTON :
                        // - A un retour visuel natif (opacité au toucher)
                        // - Est reconnu comme un bouton par VoiceOver (accessibilité)
                        // - Tout son label est cliquable automatiquement
                        Button {
                            buttonHits += 1
                        } label: {
                            VStack(spacing: 4) {
                                Text("Button")
                                    .font(.headline)
                                Text("\(buttonHits) clic(s)")
                                    .font(.caption.monospacedDigit())
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue.opacity(0.15), in: RoundedRectangle(cornerRadius: 14))
                        }

                        // SIMPLE VUE + .onTapGesture :
                        // - Pas d'effet visuel automatique au clic
                        // - Pas d'accessibilité bouton par défaut
                        // - Utile surtout pour des gestes personnalisés (double tap, coordonnées, etc.)
                        VStack(spacing: 4) {
                            Text(".onTapGesture")
                                .font(.headline)
                            Text("\(tapHits) clic(s)")
                                .font(.caption.monospacedDigit())
                        }
                        .foregroundStyle(.orange)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.orange.opacity(0.15), in: RoundedRectangle(cornerRadius: 14))
                        .onTapGesture {
                            tapHits += 1
                        }
                    }
                }

                Divider()

                // Zones vides / transparentes
                VStack(alignment: .leading, spacing: 14) {
                    Text("2. Le piège de la transparence")
                        .font(.headline)

                    // CAS A : Sans .contentShape(Rectangle())
                    // Le Spacer() et les zones transparentes ne captent pas le tap
                    // Il faut taper pile sur les lettres ou l'icône
                    VStack(alignment: .leading, spacing: 6) {
                        Label("SANS .contentShape(Rectangle())", systemImage: "xmark.circle.fill")
                            .font(.caption.bold())
                            .foregroundStyle(.red)

                        HStack {
                            Text("Seul le texte est tappable")
                                .font(.subheadline.bold())
                            Spacer()
                            Text("\(withoutShapeHits)")
                                .font(.headline.monospacedDigit())
                            Image(systemName: "hand.tap")
                        }
                        .padding()
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.red, style: StrokeStyle(lineWidth: 2, dash: [6, 4]))
                        )
                        .onTapGesture {
                            withoutShapeHits += 1
                        }
                    }

                    // CAS B : Avec .contentShape(Rectangle())
                    // .contentShape(Rectangle()) force SwiftUI à considérer tout le rectangle comme zone tactile cliquable
                    VStack(alignment: .leading, spacing: 6) {
                        Label("AVEC .contentShape(Rectangle())", systemImage: "checkmark.circle.fill")
                            .font(.caption.bold())
                            .foregroundStyle(.green)

                        HStack {
                            Text("Toute la HStack est tappable")
                                .font(.subheadline.bold())
                            Spacer()
                            Text("\(withShapeHits)")
                                .font(.headline.monospacedDigit())
                            Image(systemName: "hand.tap.fill")
                        }
                        .padding()
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.green, lineWidth: 2)
                        )
                        // Toujours placer .contentShape(...) avant .onTapGesture
                        .contentShape(Rectangle())
                        .onTapGesture {
                            withShapeHits += 1
                        }
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Hit Testing")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        HitTestingDemoView()
    }
}

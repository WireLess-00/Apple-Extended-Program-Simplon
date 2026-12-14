import SwiftUI

// - @GestureState : valeur Temporaire. Dès que le doigt lâche l'écran (ou si le geste est annulé),
//   SwiftUI la remet Auto à sa valeur initiale
// - @State : valeur Persistante en mémoire
struct GestureStateVsStateDemoView: View {
    @GestureState private var elasticOffset: CGSize = .zero
    @State private var stickyOffset: CGSize = .zero

    var body: some View {
        VStack(spacing: 20) {
            HStack(spacing: 24) {

                //@GestureState (effet élastique / retour auto)
                VStack {
                    Text("@GestureState")
                        .font(.headline)
                        .foregroundStyle(.purple)

                    Spacer()

                    ZStack {
                        Circle()
                            .strokeBorder(style: StrokeStyle(lineWidth: 2, dash: [5, 5]))
                            .foregroundStyle(.purple.opacity(0.35))
                            .frame(width: 100, height: 100)

                        Circle()
                            .fill(Color.purple.gradient)
                            .frame(width: 90, height: 90)
                            .overlay {
                                Image(systemName: "arrow.uturn.backward")
                                    .font(.title2.bold())
                                    .foregroundStyle(.white)
                            }
                            .offset(elasticOffset)
                            // Anime le retour automatique quand elasticOffset repasse à .zero
                            .animation(.spring(response: 0.35, dampingFraction: 0.65), value: elasticOffset)
                            .gesture(
                                DragGesture()
                                    // Avec @GestureState, on utilise .updating($variable) et pas .onChanged
                                    .updating($elasticOffset) { value, state, _ in
                                        // "state" est la copie modifiable de elasticOffset pendant le geste
                                        state = value.translation
                                    }
                                    // Pas besoin de .onEnded : au relâchement, elasticOffset revient à zéro
                            )
                    }

                    Spacer()

                    Text("x: \(Int(elasticOffset.width))  y: \(Int(elasticOffset.height))")
                        .font(.caption.monospacedDigit())
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(.purple.opacity(0.12), in: Capsule())
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 20))

                // @State (reste collé où on le lâche)
                VStack(spacing: 12) {
                    Text("@State")
                        .font(.headline)
                        .foregroundStyle(.orange)

                    Spacer()

                    ZStack {
                        Circle()
                            .strokeBorder(style: StrokeStyle(lineWidth: 2, dash: [5, 5]))
                            .foregroundStyle(.orange.opacity(0.35))
                            .frame(width: 100, height: 100)

                        Circle()
                            .fill(Color.orange.gradient)
                            .frame(width: 90, height: 90)
                            .overlay {
                                Image(systemName: "pin.fill")
                                    .font(.title2.bold())
                                    .foregroundStyle(.white)
                            }
                            .offset(stickyOffset)
                            .gesture(
                                DragGesture()
                                    // Avec @State, on met à jour dans .onChanged -> la valeur reste sauvegardée au relâchement
                                    .onChanged { value in
                                        stickyOffset = value.translation
                                    }
                            )
                    }

                    Spacer()

                    Text("x: \(Int(stickyOffset.width))  y: \(Int(stickyOffset.height))")
                        .font(.caption.monospacedDigit())
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(.orange.opacity(0.12), in: Capsule())
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 20))
            }
            .padding(.horizontal)

            Button("Remettre @State à zéro", systemImage: "arrow.counterclockwise") {
                withAnimation(.spring()) {
                    stickyOffset = .zero
                }
            }
            .buttonStyle(.bordered)
            .padding(.bottom)
        }
        .navigationTitle("@GestureState vs @State")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        GestureStateVsStateDemoView()
    }
}

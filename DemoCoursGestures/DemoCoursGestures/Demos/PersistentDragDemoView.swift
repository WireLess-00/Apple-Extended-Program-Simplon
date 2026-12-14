import SwiftUI

// Persistent Drag :
// Problème : value.translation repart toujours de (0, 0) à chaque glissement
// - Si on utilise seulement @State : au 2e drag, l'objet saute + nouveau déplacement
// - Solution : combiner @GestureState (déplacement du geste en cours) + @State (position cumulée validée).
struct PersistentDragDemoView: View {
    private enum Approach: String, CaseIterable, Identifiable {
        case buggy = "Piège"
        case proper = "Duo gagnant"
        var id: String { rawValue }
    }

    @State private var approach: Approach = .proper
    @State private var buggyOffset: CGSize = .zero
    @GestureState private var dragOffset: CGSize = .zero // Déplacement temporaire pendant qu'on glisse (repart à 0 à la fin)
    @State private var lastOffset: CGSize = .zero        // Position finale sauvegardée des glissements précédents

    var body: some View {
        VStack(spacing: 16) {
            Picker("Approche", selection: $approach) {
                ForEach(Approach.allCases) { item in
                    Text(item.rawValue).tag(item)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)

            Spacer()

            ZStack {
                RoundedRectangle(cornerRadius: 18)
                    .strokeBorder(style: StrokeStyle(lineWidth: 2, dash: [6, 6]))
                    .foregroundStyle(.secondary.opacity(0.3))
                    .frame(width: 140, height: 140)

                if approach == .buggy {
                    // Piège : écraser buggyOffset directement avec value.translation.
                    // Au 1er drag ça marche, mais au 2e drag value.translation recommence à 0 -> téléportation
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color.red.gradient)
                        .frame(width: 130, height: 130)
                        .shadow(color: .red.opacity(0.3), radius: 10, y: 6)
                        .overlay {
                            VStack(spacing: 6) {
                                Image(systemName: "exclamationmark.triangle.fill")
                                    .font(.title)
                                Text("Saute au\n2ᵉ drag")
                                    .font(.caption.bold())
                                    .multilineTextAlignment(.center)
                            }
                            .foregroundStyle(.white)
                        }
                        .offset(buggyOffset)
                        .gesture(
                            DragGesture()
                                .onChanged { value in
                                    buggyOffset = value.translation
                                }
                        )
                } else {
                    // Bonne manière de faire :
                    // Pendant le geste : offset = ancienne position (lastOffset) + déplacement actuel (dragOffset)
                    // À la fin (.onEnded) : on additionne le déplacement à lastOffset, pendant que dragOffset repasse à 0
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color.green.gradient)
                        .frame(width: 130, height: 130)
                        .shadow(color: .green.opacity(0.3), radius: 10, y: 6)
                        .overlay {
                            VStack(spacing: 6) {
                                Image(systemName: "checkmark.seal.fill")
                                    .font(.title)
                                Text("Fluide &\nsans saut")
                                    .font(.caption.bold())
                                    .multilineTextAlignment(.center)
                            }
                            .foregroundStyle(.white)
                        }
                        .offset(
                            x: lastOffset.width + dragOffset.width,
                            y: lastOffset.height + dragOffset.height
                        )
                        .gesture(
                            DragGesture()
                                .updating($dragOffset) { value, state, _ in
                                    state = value.translation
                                }
                                .onEnded { value in
                                    lastOffset.width += value.translation.width
                                    lastOffset.height += value.translation.height
                                }
                        )
                }
            }

            Spacer()

            // Addition des deux variables
            if approach == .proper {
                VStack(spacing: 4) {
                    Text("lastOffset (@State) : (\(Int(lastOffset.width)), \(Int(lastOffset.height)))")
                    Text("dragOffset (@GestureState) : (\(Int(dragOffset.width)), \(Int(dragOffset.height)))")
                    Text("Total affiché : (\(Int(lastOffset.width + dragOffset.width)), \(Int(lastOffset.height + dragOffset.height)))")
                        .bold()
                        .foregroundStyle(.green)
                }
                .font(.caption.monospacedDigit())
                .padding(12)
                .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 12))
            }

            Button("Réinitialiser", systemImage: "arrow.counterclockwise") {
                withAnimation(.spring()) {
                    buggyOffset = .zero
                    lastOffset = .zero
                }
            }
            .buttonStyle(.bordered)
            .padding(.bottom)
        }
        .navigationTitle("Duo gagnant")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        PersistentDragDemoView()
    }
}

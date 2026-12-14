import SwiftUI

// COMPOSITION & PRIORITÉS :
// 1. .simultaneously : deux gestes en MÊME TEMPS (zoomer + tourner simultanément).
// 2. .sequenced(before:) : un geste APRÈS l'autre (appui long PUIS glissement).
// 3. Priorités parent / enfant : .gesture vs .highPriorityGesture vs .simultaneousGesture.
struct CompositionDemoView: View {
    private enum DemoTab: String, CaseIterable, Identifiable {
        case simultaneous = ".simultaneously"
        case sequenced = ".sequenced"
        case priority = "Priorités"
        var id: String { rawValue }
    }

    private enum PriorityMode: String, CaseIterable, Identifiable {
        case standard = ".gesture"
        case high = ".highPriority"
        case both = ".simultaneous"
        var id: String { rawValue }
    }

    @State private var tab: DemoTab = .simultaneous

    // États pour l'onglet 1 (.simultaneously)
    @State private var scale: CGFloat = 1.0
    @State private var angle: Angle = .zero

    // États pour l'onglet 2 (.sequenced)
    @GestureState private var seqState: SeqState = .idle
    private enum SeqState: Equatable {
        case idle               // Au repos (verrouillé)
        case pressing           // Appui long validé -> prêt à glisser
        case dragging(CGSize)   // Glissement en cours avec décalage

        var offset: CGSize {
            if case .dragging(let s) = self { return s }
            return .zero
        }
        var isUnlocked: Bool {
            if case .dragging = self { return true }
            return false
        }
    }

    // États pour l'onglet 3 (Priorités parent / enfant)
    @State private var priorityMode: PriorityMode = .standard
    @State private var priorityLog: String = ""
    @State private var pendingHits: Set<String> = []

    var body: some View {
        VStack(spacing: 18) {
            Picker("Composition", selection: $tab) {
                ForEach(DemoTab.allCases) { item in
                    Text(item.rawValue).tag(item)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)

            switch tab {
            case .simultaneous:
                simultaneousView
            case .sequenced:
                sequencedView
            case .priority:
                priorityView
            }
        }
        .navigationTitle("Composition")
        .navigationBarTitleDisplayMode(.inline)
    }

    // ONGLET 1 : .simultaneously (Zoom + Rotation en même temps)
    private var simultaneousView: some View {
        VStack(spacing: 16) {
            Spacer()

            RoundedRectangle(cornerRadius: 24)
                .fill(Color.teal.gradient)
                .frame(width: 200, height: 200)
                .shadow(color: .teal.opacity(0.35), radius: 12, y: 6)
                .overlay {
                    VStack(spacing: 8) {
                        Image(systemName: "arrow.up.left.and.arrow.down.right")
                            .font(.largeTitle)
                        Text(String(format: "%.1fx • %d°", scale, Int(angle.degrees)))
                            .font(.headline.monospacedDigit())
                    }
                    .foregroundStyle(.white)
                }
                .scaleEffect(min(max(scale, 0.5), 2.5))
                .rotationEffect(angle)
                .gesture(
                    // Combine MagnifyGesture (first) et RotateGesture (second)
                    MagnifyGesture()
                        .simultaneously(with: RotateGesture())
                        .onChanged { value in
                            // value.first correspond au 1er geste (Magnify)
                            if let mag = value.first?.magnification {
                                scale = mag
                            }
                            // value.second correspond au 2e geste (Rotate)
                            if let rot = value.second?.rotation {
                                angle = rot
                            }
                        }
                        .onEnded { _ in
                            withAnimation(.spring()) {
                                scale = 1.0
                                angle = .zero
                            }
                        }
                )

            Spacer()
        }
    }

    // ONGLET 2 : .sequenced(before:) (Appui long 1s PUIS Drag)
    private var sequencedView: some View {
        VStack(spacing: 16) {
            Spacer()

            Circle()
                .fill(seqColor.gradient)
                .frame(width: 120, height: 120)
                .shadow(color: seqColor.opacity(0.35), radius: 12, y: 6)
                .overlay {
                    Image(systemName: seqState.isUnlocked ? "lock.open.fill" : "lock.fill")
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                }
                .scaleEffect(seqState == .idle ? 1.0 : 1.12)
                .offset(seqState.offset)
                .animation(.spring(response: 0.3, dampingFraction: 0.65), value: seqState)
                .gesture(
                    // Le DragGesture ne démarre que si le LongPressGesture d'1 seconde a réussi
                    LongPressGesture(minimumDuration: 1)
                        .sequenced(before: DragGesture())
                        .updating($seqState) { value, state, _ in
                            switch value {
                            case .first(true):
                                // Étape 1 réussie : l'utilisateur peut glisser
                                state = .pressing
                            case .second(true, let drag):
                                // Étape 2 en cours : le glissement est actif
                                state = .dragging(drag?.translation ?? .zero)
                            default:
                                state = .idle
                            }
                        }
                )

            Spacer()

            Text(seqStatus)
                .font(.subheadline.bold())
                .foregroundStyle(seqColor)
                .padding(.bottom)
        }
    }

    private var seqColor: Color {
        switch seqState {
        case .idle: return .indigo
        case .pressing: return .orange
        case .dragging: return .green
        }
    }

    private var seqStatus: String {
        switch seqState {
        case .idle: return "Verrouillé"
        case .pressing: return "Déverrouillage…"
        case .dragging: return "Déverrouillé"
        }
    }

    // ONGLET 3 : Priorités entre vue PARENT et vue ENFANT
    private var priorityView: some View {
        VStack(spacing: 18) {
            Picker("Modifier sur le parent", selection: $priorityMode) {
                ForEach(PriorityMode.allCases) { item in
                    Text(item.rawValue).tag(item)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)

            Spacer()

            // .id(priorityMode) force SwiftUI à recréer la vue proprement quand on change de mode
            parentChildBox
                .id(priorityMode)

            if !priorityLog.isEmpty {
                Text(priorityLog)
                    .font(.subheadline.bold())
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 12))
                    .padding(.horizontal)
            }

            Spacer()
        }
        .onChange(of: priorityMode) {
            priorityLog = ""
        }
    }

    // Regroupe les clics arrivés au même cycle pour afficher si le parent, l'enfant ou les deux ont réagi
    private func recordHit(_ who: String) {
        let shouldScheduleFlush = pendingHits.isEmpty
        pendingHits.insert(who)

        if shouldScheduleFlush {
            DispatchQueue.main.async {
                let hasParent = pendingHits.contains("parent")
                let hasChild = pendingHits.contains("child")
                if hasParent && hasChild {
                    priorityLog = "🟠 PARENT + 🔵 ENFANT déclenchés ensemble"
                } else if hasParent {
                    priorityLog = "🟠 PARENT déclenché"
                } else if hasChild {
                    priorityLog = "🔵 ENFANT déclenché"
                }
                pendingHits.removeAll()
            }
        }
    }

    @ViewBuilder
    private var parentChildBox: some View {
        let baseParent = ZStack {
            // Vue PARENT (orange)
            RoundedRectangle(cornerRadius: 24)
                .fill(Color.orange.opacity(0.25))
                .overlay(RoundedRectangle(cornerRadius: 24).stroke(.orange, lineWidth: 2))
                .frame(width: 260, height: 220)

            VStack {
                Text("PARENT")
                    .font(.caption.bold())
                    .foregroundStyle(.orange)
                    .padding(.top, 10)
                Spacer()
            }
            .frame(height: 220)

            // Vue ENFANT (bleue) : à l'intérieur du parent
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.blue.gradient)
                .frame(width: 140, height: 110)
                .overlay {
                    Text("ENFANT")
                        .font(.headline)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.white)
                }
                .onTapGesture {
                    recordHit("child")
                }
        }

        let parentTap = TapGesture().onEnded {
            recordHit("parent")
        }

        // RÈGLE DES PRIORITÉS EN SWIFTUI :
        switch priorityMode {
        case .standard:
            // .gesture : l'ENFANT est prioritaire par défaut si on tape sur l'enfant
            baseParent.gesture(parentTap)
        case .high:
            // .highPriorityGesture : le PARENT passe avant l'enfant et bloque le geste de l'enfant
            baseParent.highPriorityGesture(parentTap)
        case .both:
            // .simultaneousGesture : PARENT et ENFANT se déclenchent tous les deux en même temps
            baseParent.simultaneousGesture(parentTap)
        }
    }
}

#Preview {
    NavigationStack {
        CompositionDemoView()
    }
}

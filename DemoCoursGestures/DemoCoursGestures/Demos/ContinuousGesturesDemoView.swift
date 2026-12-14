import SwiftUI

// GESTES CONTINUS = gestes qui évoluent en direct tant que le doigt bouge (glisser, pincer, tourner).
// Cycle de vie :
// 1. Le geste commence et évolue -> .onChanged { value in ... } est appelé en boucle
// 2. Le doigt se relève -> .onEnded { value in ... } est appelé une fois à la fin
struct ContinuousGesturesDemoView: View {
    private enum GestureKind: String, CaseIterable, Identifiable {
        case drag = "Drag"
        case magnify = "Magnify"
        case rotate = "Rotate"
        var id: String { rawValue }
    }

    @State private var kind: GestureKind = .drag
    @State private var phase: String = "En attente"
    @State private var isActive: Bool = false

    // Valeurs temps réel pour chacun des 3 gestes
    @State private var dragTranslation: CGSize = .zero
    @State private var magnification: CGFloat = 1.0
    @State private var rotation: Angle = .zero

    var body: some View {
        VStack(spacing: 18) {
            // Sélecteur en haut pour choisir quel geste tester
            Picker("Geste", selection: $kind) {
                ForEach(GestureKind.allCases) { item in
                    Text(item.rawValue).tag(item)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)

            // Pastille qui affiche l'état actuel du cycle de vie (.onChanged ou .onEnded)
            HStack(spacing: 8) {
                Circle()
                    .fill(isActive ? Color.green : Color.blue)
                    .frame(width: 10, height: 10)
                Text(phase)
                    .font(.subheadline.bold().monospaced())
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(.thinMaterial, in: Capsule())

            Spacer()

            switch kind {
            case .drag:
                // 1. DRAG GESTURE : déplacement en X (width) et Y (height)
                demoBox(
                    icon: "arrow.up.and.down.and.arrow.left.and.right",
                    label: "width: \(Int(dragTranslation.width))\nheight: \(Int(dragTranslation.height))",
                    color: .blue
                )
                .offset(dragTranslation) // Déplace la carte selon le doigt
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            isActive = true
                            phase = ".onChanged"
                            // value.translation = distance parcourue depuis le point de départ du toucher
                            dragTranslation = value.translation
                        }
                        .onEnded { _ in
                            isActive = false
                            phase = ".onEnded"
                            // Au relâchement, on ramène la carte au centre avec un ressort
                            withAnimation(.spring()) {
                                dragTranslation = .zero
                            }
                        }
                )

            case .magnify:
                // 2. MAGNIFY GESTURE : pincement à 2 doigts pour zoomer / dézoomer
                demoBox(
                    icon: "magnifyingglass",
                    label: String(format: "magnification:\n%.2fx", magnification),
                    color: .teal
                )
                // min/max borne le zoom entre 0.4x et 2.5x pour éviter que la carte disparaisse ou explose
                .scaleEffect(min(max(magnification, 0.4), 2.5))
                .gesture(
                    MagnifyGesture()
                        .onChanged { value in
                            isActive = true
                            phase = ".onChanged"
                            magnification = value.magnification
                        }
                        .onEnded { _ in
                            isActive = false
                            phase = ".onEnded"
                            withAnimation(.spring()) {
                                magnification = 1.0
                            }
                        }
                )

            case .rotate:
                // 3. ROTATE GESTURE : rotation à 2 doigts
                demoBox(
                    icon: "rotate.right",
                    label: "rotation:\n\(Int(rotation.degrees))°",
                    color: .indigo
                )
                .rotationEffect(rotation)
                .gesture(
                    RotateGesture()
                        .onChanged { value in
                            isActive = true
                            phase = ".onChanged"
                            rotation = value.rotation
                        }
                        .onEnded { _ in
                            isActive = false
                            phase = ".onEnded"
                            withAnimation(.spring()) {
                                rotation = .zero
                            }
                        }
                )
            }

            Spacer()
        }
        .navigationTitle("Gestes continus")
        .navigationBarTitleDisplayMode(.inline)
    }

    // Carte visuelle réutilisée pour les 3 onglets
    private func demoBox(icon: String, label: String, color: Color) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .fill(color.gradient)
                .shadow(color: color.opacity(0.35), radius: 14, y: 8)

            VStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 46))
                    .foregroundStyle(.white)
                Text(label)
                    .font(.headline.monospacedDigit())
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.white)
            }
            .padding()
        }
        .frame(width: 190, height: 190)
    }
}

#Preview {
    NavigationStack {
        ContinuousGesturesDemoView()
    }
}

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                Section {
                    NavigationLink {
                        DiscreteGesturesDemoView() // Écran 1 : tap, double-tap, appui long
                    } label: {
                        SlideDemoRow(
                            title: "Gestes discrets",
                            icon: "hand.tap.fill",
                            color: .pink
                        )
                    }

                    NavigationLink {
                        HitTestingDemoView() // Écran 2 : Button vs onTapGesture et zones cliquables
                    } label: {
                        SlideDemoRow(
                            title: "Button vs onTapGesture & .contentShape",
                            icon: "rectangle.dashed",
                            color: .orange
                        )
                    }

                    NavigationLink {
                        ContinuousGesturesDemoView() // Écran 3 : Drag, Magnify, Rotate + cycle de vie
                    } label: {
                        SlideDemoRow(
                            title: "Gestes continus & cycle de vie",
                            icon: "hand.draw.fill",
                            color: .blue
                        )
                    }

                    NavigationLink {
                        GestureStateVsStateDemoView() // Écran 4 : Différence entre @GestureState et @State
                    } label: {
                        SlideDemoRow(
                            title: "@GestureState vs @State",
                            icon: "arrow.left.and.right.circle.fill",
                            color: .purple
                        )
                    }

                    NavigationLink {
                        PersistentDragDemoView() // Écran 5 : Comment garder la position après un drag sans saut
                    } label: {
                        SlideDemoRow(
                            title: "Le duo gagnant",
                            icon: "square.on.square.dashed",
                            color: .green
                        )
                    }

                    NavigationLink {
                        CompositionDemoView() // Écran 6 : Combiner plusieurs gestes + priorités parent/enfant
                    } label: {
                        SlideDemoRow(
                            title: "Composition & priorités",
                            icon: "square.stack.3d.up.fill",
                            color: .teal
                        )
                    }
                }
            }
            .navigationTitle("Gestures")
        }
    }
}

private struct SlideDemoRow: View {
    let title: String
    let icon: String
    let color: Color

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(color.gradient)
                    .frame(width: 44, height: 44)
                Image(systemName: icon)
                    .font(.title3)
                    .foregroundStyle(.white)
            }

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.headline)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ContentView()
}

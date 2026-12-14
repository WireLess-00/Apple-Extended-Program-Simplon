//
//  ContentView.swift
//  ExerciceSwitUi
//
//  Created by Apprenant 102 on 24/11/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 12) {
            ScrollView {
                VStack(spacing: 20) {
                    ZStack(alignment: .bottomLeading) {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(LinearGradient(colors: [.black, .green], startPoint: .topLeading, endPoint: .topTrailing))
                            .frame(width: 350, height: 210)
                            .shadow(radius: 10)
                            .overlay(alignment: .topTrailing) {
                                Image(systemName: "swift")
                                    .font(.system(size: 110))
                                    .foregroundStyle(.white)
                                    .opacity(0.3)
                                    .padding(15)
                            }

                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Image(systemName: "sparkles")
                                    .font(.system(size: 12))
                                Text("MASTERCLASS")
                                    .font(.system(size: 11))
                                    .fontWeight(.bold)
                            }
                            .foregroundStyle(.white)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 20))

                            Text("LayoutSwift Ui")
                                .font(.system(size: 22))
                                .fontWeight(.heavy)
                                .foregroundStyle(.white)

                            HStack {
                                Image(systemName: "mappin.and.ellipse")
                                Text("Distanciel")
                                    .fontWeight(.regular)
                                Image(systemName: "clock.fill")
                                Text("11:40")
                                    .fontWeight(.regular)
                            }
                            .font(.system(size: 13))
                            .foregroundStyle(.white)
                        }
                        .padding(24)
                    }

                    HStack {
                        VStack(spacing: 4) {
                            Text("4.9")
                                .font(.title3)
                                .fontWeight(.bold)
                            HStack(spacing: 2) {
                                Image(systemName: "star.fill")
                                    .foregroundStyle(.orange)
                                Text("Avis")
                                    .foregroundStyle(.secondary)
                            }
                            .font(.caption)
                        }
                        .frame(maxWidth: .infinity)

                        Divider()
                            .frame(height: 36)

                        VStack(spacing: 4) {
                            Text("1h")
                                .font(.title3)
                                .fontWeight(.bold)
                            Text("Durée")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity)

                        Divider()
                            .frame(height: 36)

                        VStack(spacing: 4) {
                            Text("Extended")
                                .font(.title3)
                                .fontWeight(.bold)
                                .foregroundStyle(LinearGradient(gradient: Gradient(colors: [Color.green, Color.black]), startPoint: .leading, endPoint: .trailing))
                            Text("Niveau")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .padding(.vertical, 14)
                    .background(.gray.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                    VStack(alignment: .leading, spacing: 14) {
                        Text("Au programme")
                            .font(.headline)

                        HStack(spacing: 14) {
                            Image(systemName: "square.stack.3d.up.fill")
                                .font(.title3)
                                .foregroundStyle(.green)
                                .frame(width: 44, height: 44)
                                .background(.gray.opacity(0.12))
                                .clipShape(RoundedRectangle(cornerRadius: 12))

                            VStack(alignment: .leading, spacing: 2) {
                                Text("Les conteneurs")
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                                Text("VStack, HStack, ZStack et Spacer")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }

                            Spacer()

                            Text("30 mn")
                                .font(.caption)
                                .fontWeight(.medium)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(.gray.opacity(0.15))
                                .clipShape(Capsule())
                        }

                        HStack(spacing: 14) {
                            Image(systemName: "paintbrush.pointed.fill")
                                .font(.title3)
                                .foregroundStyle(.black)
                                .frame(width: 44, height: 44)
                                .background(.green.opacity(0.12))
                                .clipShape(RoundedRectangle(cornerRadius: 12))

                            VStack(alignment: .leading, spacing: 2) {
                                Text("Chaînage des Modifiers")
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                                Text("Ordre d'application, padding et background")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }

                            Spacer()

                            Text("30 mn")
                                .font(.caption)
                                .fontWeight(.medium)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(.gray.opacity(0.15))
                                .clipShape(Capsule())
                        }
                    }

                    HStack(spacing: 12) {
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 48, height: 48)
                            .foregroundStyle(.green)
                            .padding(4)
                            .overlay {
                                Circle()
                                    .stroke(.black.opacity(0.4), lineWidth: 2)
                            }

                        VStack(alignment: .leading, spacing: 2) {
                            Text("Animé par José et Aurélien")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                            Text("Formateurs AFP")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }

                        Spacer()

                        Image(systemName: "checkmark.seal.fill")
                            .foregroundStyle(.blue)
                            .font(.title3)
                    }
                    .padding(12)
                    .overlay {
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(.gray.opacity(0.3), lineWidth: 1)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 10)
            }

            Button {
                print("Inscription validée !")
            } label: {
                HStack {
                    Image(systemName: "calendar.badge.plus")
                    Text("Je participe")
                }
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(.green)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .overlay {
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(.black.opacity(0.6), lineWidth: 1)
                }
                .shadow(color: .indigo.opacity(0.25), radius: 8, x: 0, y: 4)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 10)
        }
    }
}

#Preview {
    ContentView()
}

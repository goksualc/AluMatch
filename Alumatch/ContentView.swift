//
//  ContentView.swift
//  Alumatch
//
//  Created by Göksu Alçınkaya on 9/29/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color.white.ignoresSafeArea()

                VStack(spacing: 24) {
                    Spacer(minLength: 24)

                    // Centered abstract alumni/community illustration
                    CommunityIllustrationView()
                        .frame(width: 220, height: 220)
                        .accessibilityHidden(true)

                    // Title & Subtitle
                    VStack(spacing: 8) {
                        Text("Join Alumatch")
                            .font(.system(size: 36, weight: .bold, design: .rounded))
                            .foregroundColor(.black)
                            .multilineTextAlignment(.center)

                        Text("Become part of the Alumatch community.")
                            .font(.system(size: 17, weight: .regular, design: .rounded))
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 24)
                    }

                    Spacer()

                    // Action Buttons
                    VStack(spacing: 16) {
                        NavigationLink {
                            SignupFormView()
                                .navigationBarBackButtonHidden(false)
                        } label: {
                            Text("University Email")
                                .font(.system(size: 18, weight: .semibold, design: .rounded))
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(PrimaryFilledButtonStyle())

                        NavigationLink {
                            LinkedInLoginView()
                        } label: {
                            Text("LinkedIn")
                                .font(.system(size: 18, weight: .semibold, design: .rounded))
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(PrimaryFilledButtonStyle())

                        Button(action: {}) {
                            Text("Already have an account? Log in")
                                .font(.system(size: 15, weight: .regular, design: .rounded))
                                .foregroundColor(.gray)
                        }
                        .buttonStyle(.plain)
                        .padding(.top, 4)
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 32)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}

// MARK: - Styles & Colors

struct PrimaryFilledButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.vertical, 18)
            .background(Color.harvardRed.opacity(configuration.isPressed ? 0.85 : 1.0))
            .foregroundColor(.white)
            .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
            .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)
    }
}

extension Color {
    static let harvardRed = Color(red: 0xA5 / 255.0, green: 0x1C / 255.0, blue: 0x30 / 255.0)
}

// MARK: - Illustration
/// Minimal abstract "network" illustration to evoke an alumni community.
struct CommunityIllustrationView: View {
    var body: some View {
        ZStack {
            // connecting lines
            Path { path in
                path.move(to: CGPoint(x: 30, y: 150))
                path.addLine(to: CGPoint(x: 90, y: 90))
                path.addLine(to: CGPoint(x: 160, y: 120))
                path.addLine(to: CGPoint(x: 190, y: 60))
                path.move(to: CGPoint(x: 90, y: 90))
                path.addLine(to: CGPoint(x: 60, y: 40))
                path.move(to: CGPoint(x: 160, y: 120))
                path.addLine(to: CGPoint(x: 130, y: 170))
                path.addLine(to: CGPoint(x: 70, y: 140))
            }
            .stroke(Color.harvardRed.opacity(0.45), style: StrokeStyle(lineWidth: 3, lineCap: .round, lineJoin: .round))

            // nodes
            Group {
                Circle().fill(Color.harvardRed).frame(width: 22, height: 22).position(x: 30, y: 150)
                Circle().fill(Color.harvardRed).frame(width: 26, height: 26).position(x: 90, y: 90)
                Circle().fill(Color.harvardRed).frame(width: 18, height: 18).position(x: 160, y: 120)
                Circle().fill(Color.harvardRed).frame(width: 16, height: 16).position(x: 190, y: 60)
                Circle().fill(Color.harvardRed).frame(width: 14, height: 14).position(x: 60, y: 40)
                Circle().fill(Color.harvardRed).frame(width: 20, height: 20).position(x: 130, y: 170)
                Circle().fill(Color.harvardRed).frame(width: 16, height: 16).position(x: 70, y: 140)
            }
            .shadow(color: Color.harvardRed.opacity(0.25), radius: 4, x: 0, y: 2)
        }
        .frame(maxWidth: .infinity)
    }
}

//
//  LinkedInLoginView.swift
//  Alumatch
//
//  Created by Assistant on 9/29/25.
//

import SwiftUI
import AuthenticationServices

struct LinkedInLoginView: View {
    @StateObject private var auth = LinkedInAuth()

    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()

            VStack(spacing: 24) {
                Spacer(minLength: 24)

                // Logo + Illustration
                VStack(spacing: 12) {
                    // Simple app mark
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(Color.harvardRed.opacity(0.12))
                        .frame(width: 112, height: 112)
                        .overlay(
                            CommunityIllustrationView()
                                .frame(width: 88, height: 88)
                        )

                    Text("Sign in to Alumatch")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundColor(.black)

                    Text("Continue securely with your LinkedIn account.")
                        .font(.system(size: 16, weight: .regular, design: .rounded))
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 24)
                }

                Spacer()

                VStack(spacing: 16) {
                    Button(action: { auth.startLogin() }) {
                        HStack(spacing: 10) {
                            LinkedInMark()
                            Text("Continue with LinkedIn")
                                .font(.system(size: 18, weight: .semibold, design: .rounded))
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(LinkedInButtonStyle())

                    Button(action: {}) {
                        Text("Other login options")
                            .font(.system(size: 15, weight: .regular, design: .rounded))
                            .foregroundColor(.gray)
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 32)
            }
        }
    }
}

// MARK: - Styles & Mark

private struct LinkedInButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.vertical, 18)
            .frame(maxWidth: .infinity)
            .background(Color.linkedinBlue.opacity(configuration.isPressed ? 0.85 : 1.0))
            .foregroundColor(.white)
            .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
            .shadow(color: .black.opacity(0.06), radius: 8, x: 0, y: 4)
    }
}

private struct LinkedInMark: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 6, style: .continuous)
                .fill(Color.white)
                .frame(width: 22, height: 22)
            Text("in")
                .font(.system(size: 13, weight: .black, design: .rounded))
                .foregroundColor(.linkedinBlue)
        }
        .padding(6)
        .background(Color.white.opacity(0.18))
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
    }
}

extension Color {
    static let linkedinBlue = Color(red: 0x00 / 255.0, green: 0x77 / 255.0, blue: 0xB5 / 255.0)
}

// MARK: - OAuth

final class LinkedInAuth: NSObject, ObservableObject {
    private var session: ASWebAuthenticationSession?

    // Replace with your values
    private let clientId = "YOUR_LINKEDIN_CLIENT_ID"
    private let redirectURI = "yourapp://oauth-callback" // add URL type in project settings
    private let state = UUID().uuidString

    func startLogin() {
        guard let authorizationURL = buildAuthorizationURL() else { return }

        session = ASWebAuthenticationSession(url: authorizationURL, callbackURLScheme: URL(string: redirectURI)?.scheme) { callbackURL, error in
            // Handle callback or error here
            _ = callbackURL
            _ = error
        }
        session?.presentationContextProvider = self
        session?.prefersEphemeralWebBrowserSession = true
        session?.start()
    }

    private func buildAuthorizationURL() -> URL? {
        var components = URLComponents(string: "https://www.linkedin.com/oauth/v2/authorization")
        components?.queryItems = [
            URLQueryItem(name: "response_type", value: "code"),
            URLQueryItem(name: "client_id", value: clientId),
            URLQueryItem(name: "redirect_uri", value: redirectURI),
            URLQueryItem(name: "state", value: state),
            URLQueryItem(name: "scope", value: "r_liteprofile r_emailaddress")
        ]
        return components?.url
    }
}

extension LinkedInAuth: ASWebAuthenticationPresentationContextProviding {
    func presentationAnchor(for session: ASWebAuthenticationSession) -> ASPresentationAnchor {
        UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .first?
            .keyWindow ?? UIWindow()
    }
}



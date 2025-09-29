//
//  SignupFormView.swift
//  Alumatch
//
//  Created by Assistant on 9/29/25.
//

import SwiftUI

struct SignupFormView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var fullName: String = ""
    @State private var alumniEmail: String = ""
    @FocusState private var focusedField: Field?

    enum Field: Hashable {
        case email, password, fullName, alumniEmail
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                header

                VStack(spacing: 14) {
                    InputField(title: "Email", placeholder: "Enter your university email", text: $email, contentType: .emailAddress, keyboard: .emailAddress)
                        .focused($focusedField, equals: .email)

                    SecureInputField(title: "Password", text: $password)
                        .focused($focusedField, equals: .password)

                    InputField(title: "Full Name", placeholder: "Jane Doe", text: $fullName, contentType: .name, keyboard: .default)
                        .focused($focusedField, equals: .fullName)

                    InputField(title: "School/Alumni Email", placeholder: "you@alumni.harvard.edu", text: $alumniEmail, contentType: .emailAddress, keyboard: .emailAddress)
                        .focused($focusedField, equals: .alumniEmail)
                }
                .padding(.horizontal, 20)

                VStack(spacing: 16) {
                    Button(action: createAccount) {
                        Text("Create Account")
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
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 24)
            }
            .padding(.top, 16)
        }
        .background(Color.white.ignoresSafeArea())
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar { ToolbarItem(placement: .principal) { EmptyView() } }
        .onTapGesture { hideKeyboard() }
    }

    private var header: some View {
        VStack(spacing: 12) {
            CommunityIllustrationView()
                .frame(width: 160, height: 160)
                .padding(.top, 16)

            Text("Join Alumatch")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundColor(.black)

            Text("Sign up to connect with alumni!")
                .font(.system(size: 16, weight: .regular, design: .rounded))
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(Color.harvardRed.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .padding(.horizontal, 20)
    }

    private func createAccount() {
        // Hook up to your sign-up logic
    }
}

// MARK: - Input Components

private struct InputField: View {
    let title: String
    let placeholder: String
    @Binding var text: String
    var contentType: UITextContentType? = nil
    var keyboard: UIKeyboardType = .default

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 14, weight: .semibold, design: .rounded))
                .foregroundColor(.black)
            TextField(placeholder, text: $text)
                .textContentType(contentType)
                .keyboardType(keyboard)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled(true)
                .padding(16)
                .background(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(Color.white)
                        .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 4)
                )
        }
    }
}

private struct SecureInputField: View {
    let title: String
    @Binding var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 14, weight: .semibold, design: .rounded))
                .foregroundColor(.black)
            SecureField("••••••••", text: $text)
                .textContentType(.newPassword)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled(true)
                .padding(16)
                .background(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(Color.white)
                        .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 4)
                )
        }
    }
}

// MARK: - Utilities

private extension View {
    func hideKeyboard() {
        #if canImport(UIKit)
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
        #endif
    }
}



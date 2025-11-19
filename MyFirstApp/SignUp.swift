//
//  Button.swift
//  MyFirstApp
//
//  Created by Anastasia on 17.11.2025.
//

import SwiftUI

struct SingUpButton: View {
    @State private var login = ""
    @State private var name = ""
    @State private var surname = ""
    @State private var lastname = ""
    @State private var password = ""
    
    @State private var resultMessage = ""
    
    var body: some View {
        VStack {
            Text("Регистрация")
                .font(.system(size: 20))
                .fontWeight(.bold)
            
            Group {
                TextField("Login", text: $login)
                TextField("Name", text: $name)
                TextField("Surname", text: $surname)
                TextField("Lastname", text: $lastname)
                SecureField("Password", text: $password)
            }
            .textFieldStyle(RoundedBorderTextFieldStyle())
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.primary.opacity(0.6), lineWidth: 1)
            )
            .padding(.horizontal)
            
            Button {
                Task {
                    do {
                        let resp = try await RegisterFunc(
                            login: login,
                            name: name,
                            surname: surname,
                            lastname: lastname,
                            password: password
                        )
                        
                        resultMessage = "Успешная регистрация: \(resp.login)"
                    } catch {
                        resultMessage = "Ошибка: \(error.localizedDescription)"
                    }
                }
                
            } label: {
                Text("Sign Up")
                    .foregroundColor(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 12)
                    .background(Color.blue)
                    .cornerRadius(10)
            }
            
            if !resultMessage.isEmpty {
                Text(resultMessage)
                    .padding()
            }
        }
    }
}

#Preview {
    SingUpButton()
}

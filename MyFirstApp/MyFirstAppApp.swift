//
//  MyFirstAppApp.swift
//  MyFirstApp
//
//  Created by Anastasia on 17.11.2025.
//

import SwiftUI

@main
struct MyFirstAppApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationView {
                VStack(spacing: 20) {
                    NavigationLink(destination: SingUpButton()) {
                        HStack {
                            Image(systemName: "person.crop.circle.badge.plus")
                            Text("Регистрация")
                            Spacer()
                            Image(systemName: "chevron.right")
                        }
                        .padding()
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(10)
                    }
                    
                    NavigationLink(destination: ContentView()) {
                        HStack {
                            Image(systemName: "house")
                            Text("Всем привет!")
                            Spacer()
                            Image(systemName: "chevron.right")
                        }
                        .padding()
                        .background(Color.green.opacity(0.1))
                        .cornerRadius(10)
                    }
                    
                    NavigationLink(destination: LoginWindow()) {
                        HStack {
                            Image(systemName: "person.badge.key")
                            Text("Вход")
                            Spacer()
                            Image(systemName: "chevron.right")
                        }
                        .padding()
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(10)
                    }
                }
                    .padding()
                    .navigationTitle("Добро пожаловать!")
                }
            }
        }
    }


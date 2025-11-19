//
//  RegistrationBeck.swift
//  MyFirstApp
//
//  Created by Anastasia on 17.11.2025.
//

import Foundation

struct RegisterRequest: Codable {
    let login: String
    let name: String
    let surname: String
    let lastname: String
    let password: String
}

struct RegisterResponse: Codable {
    let login: String
    let name: String
    let surname: String
    let lastname: String
}

func RegisterFunc(login: String, name: String, surname: String, lastname: String, password: String) async throws -> RegisterResponse {
    let url = URL(string: "http://89.169.186.21:8000/api/auth/register")!

    var request = URLRequest(url: url)
    request.httpMethod = "POST"
    request.setValue("application/json", forHTTPHeaderField: "Content-Type")

    let body = RegisterRequest(login: login, name: name, surname: surname, lastname: lastname, password: password)
    request.httpBody = try JSONEncoder().encode(body)

    do {
        let (data, response) = try await URLSession.shared.data(for: request)
        
        if let httpResponse = response as? HTTPURLResponse {
            switch httpResponse.statusCode {
            case 201:
                return try JSONDecoder().decode(RegisterResponse.self, from: data)
            case 400:
                let errorResponse = try JSONDecoder().decode(LoginErrorResponse.self, from: data)
                let errorMessage = formatErrorMessage(payload: errorResponse.payload)
                
                throw NSError(domain: "LoginError", code: 400, userInfo: [NSLocalizedDescriptionKey: errorMessage])
            default:
                throw NSError(domain: "LoginError", code: httpResponse.statusCode, userInfo: [NSLocalizedDescriptionKey: "Ошибка сервера: \(httpResponse.statusCode)"])
            }
        }
    } catch {
        throw error
    }
    throw NSError(domain: "RegisterError", code: 0, userInfo: [NSLocalizedDescriptionKey: "Неизвестная ошибка"])
}

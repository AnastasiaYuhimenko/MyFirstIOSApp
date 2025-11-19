//
//  LoginService.swift
//  MyFirstApp
//
//  Created by Anastasia on 18.11.2025.
//

import Foundation


struct LoginRequest: Codable {
    let login: String
    let password: String
}

struct LoginResponse: Codable {
    let access_token: String
    let refresh_token: String
    let token_type: String
}

struct ErrorPayload: Codable {
    let password: String?
    let login: String?
}

struct LoginErrorResponse: Codable {
    let type : String
    let payload: ErrorPayload
}

func formatErrorMessage(payload: ErrorPayload) -> String? {
    let hasLogin = payload.login != nil
    let hasPassword = payload.password != nil
    
    if hasLogin {
        return payload.login
    } else if hasPassword {
        return payload.password
    }
    return "Ошибка на стороне сервера"
}

func LoginFunc(login: String, password: String) async throws -> LoginResponse {
    let url = URL(string: "http://89.169.186.21:8000/api/auth/login")!

    var request = URLRequest(url: url)
    request.httpMethod = "POST"
    request.setValue("application/json", forHTTPHeaderField: "Content-Type")

    let body = LoginRequest(login: login, password: password)
    request.httpBody = try JSONEncoder().encode(body)

    let (data, response) = try await URLSession.shared.data(for: request)
    
    if let httpResponse = response as? HTTPURLResponse {
        switch httpResponse.statusCode {
        case 200:
            return try JSONDecoder().decode(LoginResponse.self, from: data)
        case 400:
            let errorResponse = try JSONDecoder().decode(LoginErrorResponse.self, from: data)
            let errorMessage = formatErrorMessage(payload: errorResponse.payload)
            
            throw NSError(domain: "LoginError", code: 400, userInfo: [NSLocalizedDescriptionKey: errorMessage])
        default:
            throw NSError(domain: "LoginError", code: httpResponse.statusCode, userInfo: [NSLocalizedDescriptionKey: "Ошибка сервера: \(httpResponse.statusCode)"])
        }
    }
    
    throw NSError(domain: "LoginError", code: 0, userInfo: [NSLocalizedDescriptionKey: "Неизвестная ошибка"])
}

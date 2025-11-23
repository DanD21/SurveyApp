//
//  SurveyService.swift
//  SurveyApp
//
//  Created by Dan Danilescu on 06.12.2023.
//

import Foundation

protocol SurveyServiceProtocol: Sendable {
    func fetchQuestions() async throws -> [Question]
    func submitAnswer(questionId: Int, answer: String) async throws -> SubmitResult
}

enum SubmitResult: Sendable {
    case success
    case failure
}

final class SurveyService: SurveyServiceProtocol {
    private let baseURL = URL(string: "https://xm-assignment.web.app")!

    func fetchQuestions() async throws -> [Question] {
        let url = baseURL.appendingPathComponent("/questions")
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode([Question].self, from: data)
    }

    func submitAnswer(questionId: Int, answer: String) async throws -> SubmitResult {
        let url = baseURL.appendingPathComponent("/question/submit")
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: Any] = ["id": questionId, "answer": answer]
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        print("Submit Answer Response: \(httpResponse.statusCode)")
        if let responseString = String(data: data, encoding: .utf8) {
            print("Submit Answer Response Data: \(responseString)")
        }

        return httpResponse.statusCode == 200 ? .success : .failure
    }
}

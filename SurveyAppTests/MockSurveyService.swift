//
//  MockSurveyService.swift
//  SurveyAppTests
//
//  Created by Dan Danilescu on 11.12.2023.
//

import Foundation
@testable import SurveyApp

final class MockSurveyService: SurveyServiceProtocol {
    func fetchQuestions() async throws -> [Question] {
        let questions = [
            Question(id: 1, question: "Mock Question 1"),
            Question(id: 2, question: "Mock Question 2")
        ]
        return questions
    }

    func submitAnswer(questionId: Int, answer: String) async throws -> SubmitResult {
        return .success
    }
}

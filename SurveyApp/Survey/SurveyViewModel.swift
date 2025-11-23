//
//  SurveyViewModel.swift
//  SurveyApp
//
//  Created by Dan Danilescu on 06.12.2023.
//

import SwiftUI

@MainActor
final class SurveyViewModel: ObservableObject {
    @Published var questions: [Question] = []
    @Published var currentQuestionIndex: Int = 0
    @Published var submitResult: SubmitResult?
    @Published var successfulSubmissionCount: Int = 0
    @Published var submissionStatus: [Int: Bool] = [:]
    @Published var answers: [Int: String] = [:]
    @Published var errorMessage: String?

    var isFirstQuestion: Bool {
        currentQuestionIndex == 0
    }

    var isLastQuestion: Bool {
        currentQuestionIndex == questions.count - 1
    }

    var isSubmitButtonDisabled: Bool {
        currentAnswer.isEmpty || submitResult != nil
    }

    var currentQuestion: Question? {
        questions.indices.contains(currentQuestionIndex) ? questions[currentQuestionIndex] : nil
    }

    var isCurrentQuestionSubmitted: Bool {
        guard let currentQuestion = currentQuestion else { return false }
        return submissionStatus[currentQuestion.id] ?? false
    }

    var currentAnswer: String {
        get { answers[currentQuestion?.id ?? 0] ?? "" }
        set { answers[currentQuestion?.id ?? 0] = newValue }
    }

    private let surveyService: SurveyServiceProtocol

    init(surveyService: SurveyServiceProtocol) {
        self.surveyService = surveyService
        Task {
            await fetchQuestions()
        }
    }

    func fetchQuestions() async {
        do {
            questions = try await surveyService.fetchQuestions()
            errorMessage = nil
            print("Fetched questions: \(questions)")
        } catch {
            errorMessage = "Error fetching questions: \(error.localizedDescription)"
            print(errorMessage ?? "Unknown error")
        }
    }

    func moveToNextQuestion() {
        if !isLastQuestion {
            currentQuestionIndex += 1
            submitResult = nil
        }
    }

    func moveToPreviousQuestion() {
        if !isFirstQuestion {
            currentQuestionIndex -= 1
            submitResult = nil
        }
    }

    func submitAnswer() async {
        guard let currentQuestion = currentQuestion else { return }

        do {
            let result = try await surveyService.submitAnswer(questionId: currentQuestion.id, answer: currentAnswer)

            if result == .success {
                successfulSubmissionCount += 1
                submissionStatus[currentQuestion.id] = true
            } else {
                submissionStatus[currentQuestion.id] = false
            }

            submitResult = result
        } catch {
            print("Error submitting answer: \(error.localizedDescription)")
            submitResult = .failure
            submissionStatus[currentQuestion.id] = false
        }
    }

    func retrySubmission() {
        Task {
            await submitAnswer()
        }
    }

    func reset() {
        successfulSubmissionCount = 0
        submissionStatus = [:]
        currentQuestionIndex = 0
        answers = [:]
        submitResult = nil
        errorMessage = nil
    }
}

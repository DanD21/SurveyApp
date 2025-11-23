//
//  SurveyViewModelTests.swift
//  SurveyAppTests
//
//  Created by Dan Danilescu on 11.12.2023.
//

import XCTest
@testable import SurveyApp

@MainActor
final class SurveyViewModelTests: XCTestCase {
    func testFetchQuestions() async {
        // Given
        let mockService = MockSurveyService()
        let viewModel = SurveyViewModel(surveyService: mockService)

        // When
        await viewModel.fetchQuestions()

        // Then
        XCTAssertEqual(viewModel.questions.count, 2, "Expected 2 questions")
        XCTAssertEqual(viewModel.questions[0].question, "Mock Question 1")
        XCTAssertEqual(viewModel.questions[1].question, "Mock Question 2")
    }

    func testSubmitAnswer() async {
        // Given
        let mockService = MockSurveyService()
        let viewModel = SurveyViewModel(surveyService: mockService)

        // Wait for initial fetch to complete
        await viewModel.fetchQuestions()

        viewModel.currentAnswer = "Test Answer"

        // When
        await viewModel.submitAnswer()

        // Then
        XCTAssertEqual(viewModel.successfulSubmissionCount, 1, "Expected 1 successful submission")
        XCTAssertEqual(viewModel.submitResult, .success, "Expected success result")
        XCTAssertTrue(viewModel.isCurrentQuestionSubmitted, "Expected current question to be marked as submitted")
    }

    func testMoveToNextQuestion() async {
        // Given
        let viewModel = SurveyViewModel(surveyService: MockSurveyService())

        // Wait for initial fetch
        await viewModel.fetchQuestions()

        // When
        viewModel.moveToNextQuestion()

        // Then
        XCTAssertEqual(viewModel.currentQuestionIndex, 1, "Expected to move to the next question")
    }

    func testMoveToPreviousQuestion() async {
        // Given
        let viewModel = SurveyViewModel(surveyService: MockSurveyService())

        // Wait for initial fetch
        await viewModel.fetchQuestions()

        viewModel.moveToNextQuestion()

        // When
        viewModel.moveToPreviousQuestion()

        // Then
        XCTAssertEqual(viewModel.currentQuestionIndex, 0, "Expected to move to the previous question")
    }

    func testUIReset() async {
        // Given
        let viewModel = SurveyViewModel(surveyService: MockSurveyService())

        // Wait for initial fetch
        await viewModel.fetchQuestions()

        viewModel.moveToNextQuestion()
        viewModel.currentAnswer = "Test"
        await viewModel.submitAnswer()

        // When
        viewModel.reset()

        // Then
        XCTAssertEqual(viewModel.currentQuestionIndex, 0, "Expected to reset to the first question")
        XCTAssertEqual(viewModel.successfulSubmissionCount, 0, "Expected successful submission count to be reset")
        XCTAssertFalse(viewModel.isCurrentQuestionSubmitted, "Expected current question to be marked as not submitted")
        XCTAssertNil(viewModel.errorMessage, "Expected error message to be nil")
    }
}

# Survey App

A simple SwiftUI app for surveys using MVVM architecture and Swift 6 concurrency. This app allows users to navigate through survey questions, submit answers, and view submission results.

## Implemented Features

- **MVVM Architecture:** Organized code structure using Model-View-ViewModel architecture.
- **Swift 6 Concurrency:** Modern async/await patterns throughout the codebase.
- **Strict Concurrency Checking:** Full compliance with Swift 6's Sendable protocol and @MainActor annotations.
- **Unit Tests:** Comprehensive async unit tests for ViewModel logic and SurveyService integration.
- **UI Tests:** End-to-end UI tests to ensure a smooth user experience.
- **Error Handling:** Improved error handling with user-facing error messages.

## Requirements

The development of this app was guided by the following requirements:

### Code Structure

- Maintain a clean and organized code structure.
- Utilize MVVM architecture for better separation of concerns.

### Asynchronous Programming

- Implement asynchronous programming using Swift 6's async/await concurrency model.
- Utilize @MainActor for thread-safe UI updates.
- Apply Sendable protocol for safe cross-concurrency data sharing.

### Testing

- Include comprehensive unit tests for ViewModel logic and SurveyService integration.
- Implement UI tests to cover the entire survey flow.

### Error Handling

- Handle errors gracefully, especially when interacting with external services.

## Getting Started

1. Clone the repository.
2. Open the project in Xcode.
3. Build and run the SurveyApp target.

## Known Issues

- Occasionally, the server intentionally returns a 400 status code, simulating error conditions.

## Unit Tests

- Unit tests cover ViewModel logic, SurveyService interactions, and error handling.
- Some tests may fail due to intentional server responses.

## UI Tests

- UI tests cover the entire survey flow, from starting the survey to submitting answers.

## Contributing

Feel free to contribute by opening issues or submitting pull requests.

## Swift 6 Modernization

This app has been modernized to use Swift 6 concurrency features:

- **Removed Combine dependency:** Replaced all Combine publishers with async/await patterns
- **@MainActor annotations:** Ensures all UI updates happen on the main thread
- **Sendable compliance:** All model types and protocols are Sendable for safe concurrency
- **Modern async tests:** All tests use async/await instead of expectations and delays
- **Cleaner error handling:** Simplified error propagation with try/catch blocks

## License

This project is licensed under the [MIT License](LICENSE).


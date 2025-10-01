import XCTest
@testable import MovieQuiz
import UIKit

// MARK: - Тесты для MovieQuizPresenter

final class MovieQuizPresenterTests: XCTestCase {

    func testConvertModelToViewModel_DefaultIndex() {
        // Arrange
        let mockViewController = MockMovieQuizViewController()
        let presenter = MovieQuizPresenter(viewController: mockViewController)

        let imageData = UIImage(systemName: "star")!.pngData()!
        let question = QuizQuestion(
            image: imageData,
            text: "First question?",
            correctAnswer: true
        )

        // Act
        let viewModel = presenter.convert(model: question)

        // Assert
        XCTAssertEqual(viewModel.question, "First question?")
        XCTAssertEqual(viewModel.questionNumber, "1/10")
        XCTAssertNotNil(viewModel.image)
    }
}

// MARK: - Мок контроллера

final class MockMovieQuizViewController: MovieQuizViewControllerProtocol {
    func show(quiz step: QuizStepViewModel) {}
    func show(quiz result: QuizResultsViewModel) {}
    func highlightImageBorder(isCorrectAnswer: Bool) {}
    func showLoadingIndicator() {}
    func hideLoadingIndicator() {}
    func showNetworkError(message: String) {}
}

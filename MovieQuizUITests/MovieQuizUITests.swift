import XCTest

final class MovieQuizUITests: XCTestCase {
    // swiftlint:disable:next implicitly_unwrapped_optional
    var app: XCUIApplication!
    
    override func setUpWithError() throws {
        try super.setUpWithError()
        
        app = XCUIApplication()
        app.launch()
        
        continueAfterFailure = false
    }
    
    override func tearDownWithError() throws {
        try super.tearDownWithError()
        
        app.terminate()
        app = nil
    }
    
    func testYesButton() {
        sleep(3)
        
        let firstPoster = app.images["Poster"]
        let firstPosterData = firstPoster.screenshot().pngRepresentation
        
        app.buttons["Yes"].tap()
        sleep(3)
        
        let secondPoster = app.images["Poster"]
        let secondPosterData = secondPoster.screenshot().pngRepresentation
        
        XCTAssertNotEqual(firstPosterData, secondPosterData)
    }
    
    func testNoButton() {
        sleep(3)
        
        let firstPoster = app.images["Poster"]
        let firstPosterData = firstPoster.screenshot().pngRepresentation
        
        app.buttons["No"].tap()
        sleep(3)
        
        let secondPoster = app.images["Poster"]
        let secondPosterData = secondPoster.screenshot().pngRepresentation
        
        XCTAssertNotEqual(firstPosterData, secondPosterData)
    }
    
    func testGameFinish() {
        for _ in 1...10 {
            app.buttons["No"].tap()
            // Лучше убрать sleep или заменить ожиданием, если UI тормозит
        }
        
        let alert = app.alerts["Этот раунд окончен!"]
        
        let existsPredicate = NSPredicate(format: "exists == true")
        expectation(for: existsPredicate, evaluatedWith: alert, handler: nil)
        waitForExpectations(timeout: 5, handler: nil)
        
        XCTAssertTrue(alert.exists)
        XCTAssertEqual(alert.label, "Этот раунд окончен!")
        XCTAssertEqual(alert.buttons.firstMatch.label, "Сыграть ещё раз")
    }
    
    func testAlertDismiss() {
        let noButton = app.buttons["No"]
        expectation(for: NSPredicate(format: "exists == true"), evaluatedWith: noButton)
        waitForExpectations(timeout: 5)
        
        for _ in 1...10 {
            noButton.tap()
            sleep(1)
        }
        
        let alert = app.alerts["Этот раунд окончен!"]
        expectation(for: NSPredicate(format: "exists == true"), evaluatedWith: alert)
        waitForExpectations(timeout: 5)
        
        alert.buttons.firstMatch.tap()
        
        let counterLabel = app.staticTexts["Index"]  // Убедись, что это счетчик!
        
        let expectedTextPredicate = NSPredicate(format: "label == %@", "1/10")
        expectation(for: expectedTextPredicate, evaluatedWith: counterLabel)
        waitForExpectations(timeout: 5)
        
        XCTAssertEqual(counterLabel.label, "1/10")
        XCTAssertFalse(alert.exists)
    }
}

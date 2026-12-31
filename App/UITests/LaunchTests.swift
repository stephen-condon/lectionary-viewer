import XCTest

final class LaunchTests: XCTestCase {
    @MainActor
    func testLaunchShowsTitle() {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.staticTexts["Lectionary"].waitForExistence(timeout: 30))
    }
}

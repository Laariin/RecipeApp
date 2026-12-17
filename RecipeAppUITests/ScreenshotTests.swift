import XCTest

// Runs the real app in the iOS Simulator and saves the 4 screenshots for the exam.
final class ScreenshotTests: XCTestCase {

    let app = XCUIApplication()

    override func setUp() {
        continueAfterFailure = true
        app.launch()
    }

    private func save(_ name: String) {
        let shot = XCUIScreen.main.screenshot()

        let attachment = XCTAttachment(screenshot: shot)
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)

        if let dir = ProcessInfo.processInfo.environment["SCREENSHOT_DIR"] {
            let url = URL(fileURLWithPath: dir).appendingPathComponent("\(name).png")
            try? shot.pngRepresentation.write(to: url)
        }
    }

    func testTakeExamScreenshots() {
        // Task 1 — Recipe list
        XCTAssertTrue(app.navigationBars["My Recipes"].waitForExistence(timeout: 20))
        sleep(10) // give the images time to load
        save("Task1_RecipeList")

        // Task 2 — Search
        let search = app.searchFields.firstMatch
        XCTAssertTrue(search.waitForExistence(timeout: 10))
        search.tap()
        search.typeText("Salad")
        sleep(3)
        save("Task2_Search")

        // Task 3 — Detail view (Greek Salad starts as NOT favorite)
        app.staticTexts["Greek Salad"].firstMatch.tap()
        if !app.navigationBars["Details"].waitForExistence(timeout: 5) {
            app.staticTexts["Greek Salad"].firstMatch.tap()
        }
        XCTAssertTrue(app.navigationBars["Details"].waitForExistence(timeout: 10))
        sleep(6)
        save("Task3_Detail")

        // Task 4 — Toggle favorite in the detail view
        let addButton = app.buttons
            .matching(NSPredicate(format: "label CONTAINS 'Add to Favorites'"))
            .firstMatch
        XCTAssertTrue(addButton.waitForExistence(timeout: 5))
        addButton.tap()
        sleep(2)
        save("Task4_Detail_AfterToggle")

        // Extra — back to the full list showing red and gray hearts
        app.navigationBars.buttons.element(boundBy: 0).tap()
        sleep(1)
        let cancel = app.buttons["Cancel"]
        if cancel.waitForExistence(timeout: 3) { cancel.tap() }
        sleep(4)
        save("Task4_List_Hearts")
    }
}

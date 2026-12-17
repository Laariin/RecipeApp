import XCTest

// Runs the real app in the iOS Simulator and saves the exam screenshots.
// Each step saves the phone screen, and asks the Mac to capture the whole Simulator window.
final class ScreenshotTests: XCTestCase {

    let app = XCUIApplication()
    let env = ProcessInfo.processInfo.environment

    override func setUp() {
        continueAfterFailure = true
        app.launch()
    }

    private func capture(_ name: String) {
        let shot = XCUIScreen.main.screenshot()
        let attachment = XCTAttachment(screenshot: shot)
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)

        if let dir = env["SCREENSHOT_DIR"] {
            let url = URL(fileURLWithPath: dir).appendingPathComponent("\(name).png")
            try? shot.pngRepresentation.write(to: url)
        }

        // Ask the Mac to take a picture of the Simulator window, and wait for it
        if let dir = env["MARKER_DIR"] {
            let ready = URL(fileURLWithPath: dir).appendingPathComponent("\(name).ready").path
            let done = URL(fileURLWithPath: dir).appendingPathComponent("\(name).done").path
            FileManager.default.createFile(atPath: ready, contents: Data())
            let deadline = Date().addingTimeInterval(20)
            while !FileManager.default.fileExists(atPath: done) && Date() < deadline {
                usleep(250_000)
            }
        }
    }

    func testTakeExamScreenshots() {
        // Task 1 — Recipe list
        XCTAssertTrue(app.navigationBars["My Recipes"].waitForExistence(timeout: 20))
        sleep(3)
        capture("Task1_RecipeList")

        // Task 2 — Search
        let search = app.searchFields.firstMatch
        XCTAssertTrue(search.waitForExistence(timeout: 10))
        search.tap()
        search.typeText("Salad")
        sleep(2)
        capture("Task2_Search")

        // Task 3 — Detail view (Greek Salad starts as NOT favorite)
        app.staticTexts["Greek Salad"].firstMatch.tap()
        if !app.navigationBars["Details"].waitForExistence(timeout: 5) {
            app.staticTexts["Greek Salad"].firstMatch.tap()
        }
        XCTAssertTrue(app.navigationBars["Details"].waitForExistence(timeout: 10))
        sleep(2)
        capture("Task3_Detail")

        // Task 4 — Toggle favorite in the detail view
        let addButton = app.buttons
            .matching(NSPredicate(format: "label CONTAINS 'Add to Favorites'"))
            .firstMatch
        XCTAssertTrue(addButton.waitForExistence(timeout: 5))
        addButton.tap()
        let removeButton = app.buttons
            .matching(NSPredicate(format: "label CONTAINS 'Remove from Favorites'"))
            .firstMatch
        XCTAssertTrue(removeButton.waitForExistence(timeout: 5),
                      "Detail screen did not update after tapping Add to Favorites")
        sleep(1)
        capture("Task4_Detail_AfterToggle")

        // Extra — back to the full list showing red and gray hearts
        app.navigationBars.buttons.element(boundBy: 0).tap()
        sleep(1)
        let cancel = app.buttons["Cancel"]
        if cancel.waitForExistence(timeout: 3) { cancel.tap() }
        sleep(2)
        capture("Task4_List_Hearts")
    }
}

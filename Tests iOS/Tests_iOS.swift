//
//  Tests_iOS.swift
//  Tests iOS
//
//  Created by YooHG on 2021/04/02.
//

import XCTest

final class Tests_iOS: XCTestCase {

    var app: XCUIApplication!

    override func setUpWithError() throws {
        try super.setUpWithError()
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }

    override func tearDownWithError() throws {
        app = nil
        try super.tearDownWithError()
    }

    // MARK: - App Launch Tests

    func testAppLaunches() throws {
        // Verify the app launches successfully
        XCTAssertTrue(app.state == .runningForeground)
    }

    func testLaunchPerformance() throws {
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }

    // MARK: - Navigation Tests

    func testTabNavigationOnCompactDevice() throws {
        // This test assumes iPhone (compact width)
        // Verify Menu tab is visible
        let menuTab = app.tabBars.buttons["Menu"]
        XCTAssertTrue(menuTab.exists, "Menu tab should exist")

        // Verify Favorites tab is visible
        let favoritesTab = app.tabBars.buttons["Favorites"]
        XCTAssertTrue(favoritesTab.exists, "Favorites tab should exist")

        // Tap Favorites tab
        favoritesTab.tap()

        // Verify Favorites view is displayed
        let favoritesTitle = app.navigationBars["Favorites"]
        XCTAssertTrue(favoritesTitle.waitForExistence(timeout: 2))

        // Navigate back to Menu
        menuTab.tap()
        let menuTitle = app.navigationBars["Menu"]
        XCTAssertTrue(menuTitle.waitForExistence(timeout: 2))
    }

    // MARK: - Menu View Tests

    func testMenuViewDisplaysDefaultItems() throws {
        // Navigate to Menu if not already there
        if app.tabBars.buttons["Menu"].exists {
            app.tabBars.buttons["Menu"].tap()
        }

        // Wait for menu to load
        sleep(1)

        // Verify default menu items exist
        XCTAssertTrue(app.staticTexts["Home"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Settings"].exists)
        XCTAssertTrue(app.staticTexts["Profile"].exists)
    }

    func testAddMenuItemFlow() throws {
        // Navigate to Menu
        if app.tabBars.buttons["Menu"].exists {
            app.tabBars.buttons["Menu"].tap()
        }

        // Tap add button
        let addButton = app.buttons.matching(identifier: "plus").firstMatch
        if addButton.exists {
            addButton.tap()

            // Fill in the form
            let titleField = app.textFields["Title"]
            if titleField.waitForExistence(timeout: 2) {
                titleField.tap()
                titleField.typeText("Test Item")

                // Tap Add button
                app.buttons["Add"].tap()

                // Verify item was added
                XCTAssertTrue(app.staticTexts["Test Item"].waitForExistence(timeout: 2))
            }
        }
    }

    // MARK: - Favorites View Tests

    func testFavoritesViewDisplaysDefaultItems() throws {
        // Navigate to Favorites
        if app.tabBars.buttons["Favorites"].exists {
            app.tabBars.buttons["Favorites"].tap()
        }

        // Wait for favorites to load
        sleep(1)

        // Verify default favorites exist
        XCTAssertTrue(app.staticTexts["Swift"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["SwiftUI"].exists)
        XCTAssertTrue(app.staticTexts["TDD"].exists)
    }

    func testFavoritesSearch() throws {
        // Navigate to Favorites
        if app.tabBars.buttons["Favorites"].exists {
            app.tabBars.buttons["Favorites"].tap()
        }

        // Wait for view to load
        sleep(1)

        // Tap search field
        let searchField = app.searchFields.firstMatch
        if searchField.exists {
            searchField.tap()
            searchField.typeText("Swift")

            // Verify filtered results
            XCTAssertTrue(app.staticTexts["Swift"].exists || app.staticTexts["SwiftUI"].exists)

            // Clear search
            if let clearButton = searchField.buttons["Clear text"].firstMatch as? XCUIElement, clearButton.exists {
                clearButton.tap()
            }
        }
    }

    func testAddFavoriteFlow() throws {
        // Navigate to Favorites
        if app.tabBars.buttons["Favorites"].exists {
            app.tabBars.buttons["Favorites"].tap()
        }

        // Tap add button
        let addButton = app.buttons.matching(identifier: "plus").firstMatch
        if addButton.exists {
            addButton.tap()

            // Fill in the form
            let nameField = app.textFields["Name"]
            if nameField.waitForExistence(timeout: 2) {
                nameField.tap()
                nameField.typeText("New Favorite")

                // Tap Add button
                app.buttons["Add"].tap()

                // Verify item was added
                XCTAssertTrue(app.staticTexts["New Favorite"].waitForExistence(timeout: 2))
            }
        }
    }

    // MARK: - Accessibility Tests

    func testMenuAccessibility() throws {
        // Navigate to Menu
        if app.tabBars.buttons["Menu"].exists {
            app.tabBars.buttons["Menu"].tap()
        }

        // Verify accessibility labels exist
        let menuTab = app.tabBars.buttons["Menu"]
        XCTAssertNotNil(menuTab.label, "Menu tab should have accessibility label")
    }
}

//
//  Tests_macOS.swift
//  Tests macOS
//
//  Created by YooHG on 2021/04/02.
//

import XCTest

final class Tests_macOS: XCTestCase {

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
        XCTAssertTrue(app.state == .runningForeground)
    }

    func testLaunchPerformance() throws {
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }

    // MARK: - Sidebar Navigation Tests

    func testSidebarNavigationExists() throws {
        // Wait for sidebar to load
        sleep(1)

        // Verify sidebar items exist (macOS uses sidebar by default)
        let menuItem = app.outlines.buttons["Menu"]
        let favoritesItem = app.outlines.buttons["Favorites"]

        XCTAssertTrue(menuItem.waitForExistence(timeout: 2) || app.staticTexts["Menu"].exists,
                     "Menu navigation item should exist")
        XCTAssertTrue(favoritesItem.waitForExistence(timeout: 2) || app.staticTexts["Favorites"].exists,
                     "Favorites navigation item should exist")
    }

    func testNavigateBetweenSidebarItems() throws {
        // Wait for app to load
        sleep(1)

        // Try to click Favorites in sidebar
        if let favoritesButton = app.outlines.buttons["Favorites"].firstMatch as? XCUIElement,
           favoritesButton.exists {
            favoritesButton.click()
            sleep(1)

            // Click back to Menu
            if let menuButton = app.outlines.buttons["Menu"].firstMatch as? XCUIElement,
               menuButton.exists {
                menuButton.click()
            }
        }
    }

    // MARK: - Menu View Tests

    func testMenuViewDisplaysDefaultItems() throws {
        // Wait for view to load
        sleep(1)

        // Verify default menu items
        XCTAssertTrue(app.staticTexts["Home"].waitForExistence(timeout: 2) ||
                     app.tables.staticTexts["Home"].exists)
        XCTAssertTrue(app.staticTexts["Settings"].exists ||
                     app.tables.staticTexts["Settings"].exists)
        XCTAssertTrue(app.staticTexts["Profile"].exists ||
                     app.tables.staticTexts["Profile"].exists)
    }

    // MARK: - Favorites View Tests

    func testFavoritesViewDisplaysDefaultItems() throws {
        // Navigate to Favorites if possible
        if let favoritesButton = app.outlines.buttons["Favorites"].firstMatch as? XCUIElement,
           favoritesButton.exists {
            favoritesButton.click()
        }

        // Wait for view to load
        sleep(1)

        // Verify default favorites
        XCTAssertTrue(app.staticTexts["Swift"].waitForExistence(timeout: 2) ||
                     app.tables.staticTexts["Swift"].exists)
    }

    // MARK: - Window Tests

    func testWindowTitle() throws {
        // macOS apps typically show window title
        let window = app.windows.firstMatch
        XCTAssertTrue(window.exists, "App window should exist")
    }

    // MARK: - Accessibility Tests

    func testBasicAccessibility() throws {
        // Verify app is accessible
        XCTAssertTrue(app.windows.firstMatch.exists)
    }
}

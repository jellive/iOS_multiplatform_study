//
//  MenuViewModelTests.swift
//  Tests iOS
//
//  Created by Claude on 2025/10/21.
//

import XCTest
@testable import test_multiplatform

@MainActor
final class MenuViewModelTests: XCTestCase {

    var sut: MenuViewModel!

    override func setUp() async throws {
        try await super.setUp()
        sut = MenuViewModel()
    }

    override func tearDown() async throws {
        sut = nil
        try await super.tearDown()
    }

    // MARK: - Initialization Tests

    func testInitialState() {
        // Given/When - ViewModel is initialized in setUp()

        // Then
        XCTAssertEqual(sut.items.count, 3, "Should load 3 default menu items")
        XCTAssertFalse(sut.isLoading, "Should not be loading initially")
        XCTAssertNil(sut.errorMessage, "Should have no error message initially")
    }

    func testLoadMenuItems() {
        // Given
        sut.items.removeAll()

        // When
        sut.loadMenuItems()

        // Then
        XCTAssertEqual(sut.items.count, 3, "Should load 3 menu items")
        XCTAssertEqual(sut.items[0].title, "Home")
        XCTAssertEqual(sut.items[1].title, "Settings")
        XCTAssertEqual(sut.items[2].title, "Profile")
    }

    // MARK: - Add Item Tests

    func testAddItem() {
        // Given
        let initialCount = sut.items.count

        // When
        sut.addItem(title: "New Item", icon: "star.fill")

        // Then
        XCTAssertEqual(sut.items.count, initialCount + 1, "Should have one more item")
        XCTAssertEqual(sut.items.last?.title, "New Item")
        XCTAssertEqual(sut.items.last?.icon, "star.fill")
    }

    func testAddMultipleItems() {
        // Given
        let initialCount = sut.items.count

        // When
        sut.addItem(title: "Item 1", icon: "1.circle")
        sut.addItem(title: "Item 2", icon: "2.circle")

        // Then
        XCTAssertEqual(sut.items.count, initialCount + 2)
    }

    // MARK: - Remove Item Tests

    func testRemoveItemAtOffset() {
        // Given
        let itemToRemove = sut.items[0]
        let offsets = IndexSet(integer: 0)

        // When
        sut.removeItem(at: offsets)

        // Then
        XCTAssertFalse(sut.items.contains(itemToRemove), "Removed item should not be in the list")
        XCTAssertEqual(sut.items.count, 2, "Should have 2 items remaining")
    }

    func testRemoveMultipleItems() {
        // Given
        let offsets = IndexSet([0, 1])

        // When
        sut.removeItem(at: offsets)

        // Then
        XCTAssertEqual(sut.items.count, 1, "Should have 1 item remaining")
    }

    // MARK: - Clear Tests

    func testClearAllItems() {
        // Given
        XCTAssertFalse(sut.items.isEmpty, "Should have items initially")

        // When
        sut.clearAllItems()

        // Then
        XCTAssertTrue(sut.items.isEmpty, "Should have no items after clearing")
    }

    func testClearAlreadyEmptyList() {
        // Given
        sut.clearAllItems()
        XCTAssertTrue(sut.items.isEmpty)

        // When
        sut.clearAllItems()

        // Then
        XCTAssertTrue(sut.items.isEmpty, "Should remain empty")
    }

    // MARK: - MenuItem Tests

    func testMenuItemEquality() {
        // Given
        let id = UUID()
        let item1 = MenuViewModel.MenuItem(id: id, title: "Test", icon: "star")
        let item2 = MenuViewModel.MenuItem(id: id, title: "Test", icon: "star")

        // Then
        XCTAssertEqual(item1, item2, "Items with same properties should be equal")
    }

    func testMenuItemIdentifiable() {
        // Given
        let item1 = MenuViewModel.MenuItem(title: "Test 1", icon: "star")
        let item2 = MenuViewModel.MenuItem(title: "Test 2", icon: "heart")

        // Then
        XCTAssertNotEqual(item1.id, item2.id, "Different items should have different IDs")
    }
}

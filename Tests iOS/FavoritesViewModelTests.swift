//
//  FavoritesViewModelTests.swift
//  Tests iOS
//
//  Created by Claude on 2025/10/21.
//

import XCTest
@testable import test_multiplatform

@MainActor
final class FavoritesViewModelTests: XCTestCase {

    var sut: FavoritesViewModel!

    override func setUp() async throws {
        try await super.setUp()
        sut = FavoritesViewModel()
    }

    override func tearDown() async throws {
        sut = nil
        try await super.tearDown()
    }

    // MARK: - Initialization Tests

    func testInitialState() {
        // Given/When - ViewModel is initialized in setUp()

        // Then
        XCTAssertEqual(sut.favoriteItems.count, 3, "Should load 3 default favorites")
        XCTAssertTrue(sut.searchText.isEmpty, "Search text should be empty initially")
    }

    func testLoadFavorites() {
        // Given
        sut.favoriteItems.removeAll()

        // When
        sut.loadFavorites()

        // Then
        XCTAssertEqual(sut.favoriteItems.count, 3)
        XCTAssertEqual(sut.favoriteItems[0].name, "Swift")
        XCTAssertEqual(sut.favoriteItems[1].name, "SwiftUI")
        XCTAssertEqual(sut.favoriteItems[2].name, "TDD")
        XCTAssertTrue(sut.favoriteItems.allSatisfy { $0.isFavorite }, "All items should be favorited by default")
    }

    // MARK: - Add Favorite Tests

    func testAddFavorite() {
        // Given
        let initialCount = sut.favoriteItems.count

        // When
        sut.addFavorite(name: "Xcode")

        // Then
        XCTAssertEqual(sut.favoriteItems.count, initialCount + 1)
        XCTAssertEqual(sut.favoriteItems.last?.name, "Xcode")
        XCTAssertTrue(sut.favoriteItems.last?.isFavorite ?? false)
    }

    // MARK: - Toggle Favorite Tests

    func testToggleFavorite() {
        // Given
        let item = sut.favoriteItems[0]
        let initialState = item.isFavorite

        // When
        sut.toggleFavorite(item: item)

        // Then
        XCTAssertEqual(sut.favoriteItems[0].isFavorite, !initialState, "Favorite state should be toggled")
    }

    func testToggleFavoriteTwice() {
        // Given
        let item = sut.favoriteItems[0]
        let initialState = item.isFavorite

        // When
        sut.toggleFavorite(item: item)
        sut.toggleFavorite(item: sut.favoriteItems[0])

        // Then
        XCTAssertEqual(sut.favoriteItems[0].isFavorite, initialState, "Should return to initial state after toggling twice")
    }

    // MARK: - Remove Favorite Tests

    func testRemoveFavorite() {
        // Given
        let itemToRemove = sut.favoriteItems[0]
        let offsets = IndexSet(integer: 0)

        // When
        sut.removeFavorite(at: offsets)

        // Then
        XCTAssertFalse(sut.favoriteItems.contains(itemToRemove))
        XCTAssertEqual(sut.favoriteItems.count, 2)
    }

    // MARK: - Search Tests

    func testFilteredItemsWithEmptySearch() {
        // Given
        sut.searchText = ""

        // When
        let filtered = sut.filteredItems

        // Then
        XCTAssertEqual(filtered.count, sut.favoriteItems.count, "Should return all items when search is empty")
    }

    func testFilteredItemsWithMatchingSearch() {
        // Given
        sut.searchText = "Swift"

        // When
        let filtered = sut.filteredItems

        // Then
        XCTAssertEqual(filtered.count, 2, "Should find 'Swift' and 'SwiftUI'")
        XCTAssertTrue(filtered.allSatisfy { $0.name.contains("Swift") })
    }

    func testFilteredItemsCaseInsensitive() {
        // Given
        sut.searchText = "swift"

        // When
        let filtered = sut.filteredItems

        // Then
        XCTAssertEqual(filtered.count, 2, "Search should be case insensitive")
    }

    func testFilteredItemsWithNoMatches() {
        // Given
        sut.searchText = "NonExistent"

        // When
        let filtered = sut.filteredItems

        // Then
        XCTAssertTrue(filtered.isEmpty, "Should return empty array when no matches")
    }

    func testClearSearch() {
        // Given
        sut.searchText = "Test"

        // When
        sut.clearSearch()

        // Then
        XCTAssertTrue(sut.searchText.isEmpty, "Search text should be cleared")
    }

    // MARK: - FavoriteItem Tests

    func testFavoriteItemEquality() {
        // Given
        let id = UUID()
        let item1 = FavoritesViewModel.FavoriteItem(id: id, name: "Test", isFavorite: true)
        let item2 = FavoritesViewModel.FavoriteItem(id: id, name: "Test", isFavorite: true)

        // Then
        XCTAssertEqual(item1, item2)
    }

    func testFavoriteItemDefaultIsFavorite() {
        // Given/When
        let item = FavoritesViewModel.FavoriteItem(name: "Test")

        // Then
        XCTAssertTrue(item.isFavorite, "isFavorite should default to true")
    }
}

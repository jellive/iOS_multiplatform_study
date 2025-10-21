//
//  FavoritesViewModel.swift
//  test_multiplatform
//
//  Created by Claude on 2025/10/21.
//

import Foundation
import SwiftUI

@MainActor
@Observable
final class FavoritesViewModel {
    var favoriteItems: [FavoriteItem] = []
    var searchText: String = ""

    struct FavoriteItem: Identifiable, Equatable {
        let id: UUID
        var name: String
        var isFavorite: Bool

        init(id: UUID = UUID(), name: String, isFavorite: Bool = true) {
            self.id = id
            self.name = name
            self.isFavorite = isFavorite
        }
    }

    var filteredItems: [FavoriteItem] {
        if searchText.isEmpty {
            return favoriteItems
        } else {
            return favoriteItems.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }
    }

    init() {
        loadFavorites()
    }

    func loadFavorites() {
        favoriteItems = [
            FavoriteItem(name: "Swift"),
            FavoriteItem(name: "SwiftUI"),
            FavoriteItem(name: "TDD")
        ]
    }

    func addFavorite(name: String) {
        let newItem = FavoriteItem(name: name)
        favoriteItems.append(newItem)
    }

    func toggleFavorite(item: FavoriteItem) {
        if let index = favoriteItems.firstIndex(where: { $0.id == item.id }) {
            favoriteItems[index].isFavorite.toggle()
        }
    }

    func removeFavorite(at offsets: IndexSet) {
        favoriteItems.remove(atOffsets: offsets)
    }

    func clearSearch() {
        searchText = ""
    }
}

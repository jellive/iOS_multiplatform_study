//
//  MenuViewModel.swift
//  test_multiplatform
//
//  Created by Claude on 2025/10/21.
//

import Foundation
import SwiftUI

@MainActor
@Observable
final class MenuViewModel {
    var items: [MenuItem] = []
    var isLoading: Bool = false
    var errorMessage: String?

    struct MenuItem: Identifiable, Equatable {
        let id: UUID
        let title: String
        let icon: String

        init(id: UUID = UUID(), title: String, icon: String) {
            self.id = id
            self.title = title
            self.icon = icon
        }
    }

    init() {
        loadMenuItems()
    }

    func loadMenuItems() {
        items = [
            MenuItem(title: "Home", icon: "house.fill"),
            MenuItem(title: "Settings", icon: "gear"),
            MenuItem(title: "Profile", icon: "person.fill")
        ]
    }

    func addItem(title: String, icon: String) {
        let newItem = MenuItem(title: title, icon: icon)
        items.append(newItem)
    }

    func removeItem(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }

    func clearAllItems() {
        items.removeAll()
    }
}

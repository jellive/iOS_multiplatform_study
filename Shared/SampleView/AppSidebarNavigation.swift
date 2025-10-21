//
//  AppSidebarNavigation.swift
//  test_multiplatform
//
//  Created by YooHG on 2021/04/02.
//

import SwiftUI

struct AppSidebarNavigation: View {
    enum NavigationItem: Hashable, CaseIterable {
        case menu
        case favorites

        var title: String {
            switch self {
            case .menu: return "Menu"
            case .favorites: return "Favorites"
            }
        }

        var icon: String {
            switch self {
            case .menu: return "list.bullet"
            case .favorites: return "heart"
            }
        }

        @ViewBuilder
        var destination: some View {
            switch self {
            case .menu: View1()
            case .favorites: View2()
            }
        }
    }

    @State private var selection: NavigationItem? = .menu

    var body: some View {
        NavigationSplitView {
            List(NavigationItem.allCases, id: \.self, selection: $selection) { item in
                NavigationLink(value: item) {
                    Label(item.title, systemImage: item.icon)
                }
                .accessibilityLabel(item.title)
            }
            .listStyle(.sidebar)
            .navigationTitle("Navigation")
        } detail: {
            if let selection {
                selection.destination
            } else {
                Text("Select an item")
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    AppSidebarNavigation()
}

//
//  AppTabNavigation.swift
//  test_multiplatform (iOS)
//
//  Created by YooHG on 2021/04/02.
//

import SwiftUI

struct AppTabNavigation: View {
    enum Tab: Hashable {
        case menu
        case favorites
    }

    @State private var selection: Tab = .menu

    var body: some View {
        TabView(selection: $selection) {
            NavigationStack {
                View1()
                    .navigationTitle("Menu")
            }
            .tabItem {
                Label("Menu", systemImage: "list.bullet")
            }
            .tag(Tab.menu)

            NavigationStack {
                View2()
                    .navigationTitle("Favorites")
            }
            .tabItem {
                Label("Favorites", systemImage: "heart.fill")
            }
            .tag(Tab.favorites)
        }
    }
}

#Preview {
    AppTabNavigation()
}

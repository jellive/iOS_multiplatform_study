//
//  View2.swift
//  test_multiplatform
//
//  Created by YooHG on 2021/04/02.
//

import SwiftUI

struct View2: View {
    @State private var viewModel = FavoritesViewModel()
    @State private var showAddFavorite = false
    @State private var newFavoriteName = ""

    var body: some View {
        List {
            Section {
                ForEach(viewModel.filteredItems) { item in
                    HStack {
                        Text(item.name)

                        Spacer()

                        Image(systemName: item.isFavorite ? "heart.fill" : "heart")
                            .foregroundStyle(item.isFavorite ? .red : .gray)
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        viewModel.toggleFavorite(item: item)
                    }
                }
                .onDelete { offsets in
                    viewModel.removeFavorite(at: offsets)
                }
            } header: {
                Text("Favorites")
            }
        }
        .searchable(text: $viewModel.searchText, prompt: "Search favorites")
        .navigationTitle("Favorites")
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    showAddFavorite = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showAddFavorite) {
            NavigationStack {
                Form {
                    TextField("Name", text: $newFavoriteName)
                }
                .navigationTitle("Add Favorite")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") {
                            showAddFavorite = false
                            newFavoriteName = ""
                        }
                    }

                    ToolbarItem(placement: .confirmationAction) {
                        Button("Add") {
                            viewModel.addFavorite(name: newFavoriteName)
                            showAddFavorite = false
                            newFavoriteName = ""
                        }
                        .disabled(newFavoriteName.isEmpty)
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        View2()
    }
}

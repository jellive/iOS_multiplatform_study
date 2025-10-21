//
//  View1.swift
//  test_multiplatform
//
//  Created by YooHG on 2021/04/02.
//

import SwiftUI

struct View1: View {
    @State private var viewModel = MenuViewModel()
    @State private var showAddItem = false
    @State private var newItemTitle = ""
    @State private var newItemIcon = "star"

    var body: some View {
        List {
            Section("Menu Items") {
                ForEach(viewModel.items) { item in
                    Label(item.title, systemImage: item.icon)
                }
                .onDelete { offsets in
                    viewModel.removeItem(at: offsets)
                }
            }
        }
        .navigationTitle("Menu")
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    showAddItem = true
                } label: {
                    Image(systemName: "plus")
                }
            }

            ToolbarItem(placement: .secondaryAction) {
                Button("Clear All") {
                    viewModel.clearAllItems()
                }
                .disabled(viewModel.items.isEmpty)
            }
        }
        .sheet(isPresented: $showAddItem) {
            NavigationStack {
                Form {
                    TextField("Title", text: $newItemTitle)
                    TextField("Icon (SF Symbol)", text: $newItemIcon)
                }
                .navigationTitle("Add Menu Item")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") {
                            showAddItem = false
                            newItemTitle = ""
                            newItemIcon = "star"
                        }
                    }

                    ToolbarItem(placement: .confirmationAction) {
                        Button("Add") {
                            viewModel.addItem(title: newItemTitle, icon: newItemIcon)
                            showAddItem = false
                            newItemTitle = ""
                            newItemIcon = "star"
                        }
                        .disabled(newItemTitle.isEmpty)
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        View1()
    }
}

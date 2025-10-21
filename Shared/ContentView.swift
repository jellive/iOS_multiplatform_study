//
//  ContentView.swift
//  Shared
//
//  Created by YooHG on 2021/04/02.
//

import SwiftUI

struct ContentView: View {

    #if os(iOS)
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    #endif

    var body: some View {
        #if os(iOS)
        if horizontalSizeClass == .compact {
            AppTabNavigation()
                .tint(.green)
        } else {
            AppSidebarNavigation()
                .tint(.green)
        }
        #else
        AppSidebarNavigation()
            .tint(.green)
        #endif
    }
}

#Preview("iPad") {
    ContentView()
        .previewDevice(PreviewDevice(rawValue: "iPad Air (5th generation)"))
}

#Preview("iPhone") {
    ContentView()
        .previewDevice(PreviewDevice(rawValue: "iPhone 15 Pro"))
}

#Preview("Mac") {
    ContentView()
}

//
//  test_multiplatformApp.swift
//  Shared
//
//  Created by YooHG on 2021/04/02.
//

import SwiftUI

@main // Entry point.
struct test_multiplatformApp: App {

    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .onChange(of: scenePhase) { oldPhase, newPhase in
            switch newPhase {
            case .active:
                print("App became active")
            case .background:
                print("App moved to background")
            case .inactive:
                print("App became inactive")
            @unknown default:
                print("Unknown scene phase")
            }
        }
    }
}

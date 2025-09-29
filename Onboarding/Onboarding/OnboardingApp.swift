//
//  OnboardingApp.swift
//  Onboarding
//
//  Created by 原田伶治 on 2025/08/20.
//

import SwiftUI

@main
struct OnboardingApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}

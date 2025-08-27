//
//  UITextView_BaseApp.swift
//  UITextView_Base
//
//  Created by Yuki Sasaki on 2025/08/27.
//

import SwiftUI

@main
struct UITextView_BaseApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}

//
//  HackathonApp.swift
//  Hackathon
//
//  Created by Malek Aloulou on 12/1/25.
//

import SwiftUI
import FirebaseCore

class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()

    return true
  }
}

@main
struct HackathonApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
    
    init () {
        GooglePlacesConfig.configure()
    }
}

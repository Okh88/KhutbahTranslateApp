//
//  KhutbahTranslateApp.swift
//  KhutbahTranslateApp
//
//  Created by Malmö Yrkehögskolan on 2025-11-06.
//

import SwiftUI

@main struct KhutbahTranslateApp: App { @StateObject private var lang = AppLanguageManager() @StateObject private var pages = TranslatedPageStore() @StateObject private var webServer = WebServerManager()
var body: some Scene {
    WindowGroup {
        ContentView()
            .environmentObject(lang)
            .environmentObject(pages)
            .environmentObject(webServer)
            .environment(\.locale, Locale(identifier: lang.currentLocaleCode))
            .onAppear {
                webServer.start(store: pages)
            }
    }
}

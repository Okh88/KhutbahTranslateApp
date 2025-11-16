
//  Untitled.swift
//  KhutbahTranslateApp
//
//  Created by Malmö Yrkehögskolan on 2025-11-06.
//
import SwiftUI
struct SettingsView: View { @EnvironmentObject
    var lang: AppLanguageManager
    
    let options: [(code: String, label: String)] = [
        ("ar", "Arabic / العربية"),
        ("en", "English"),
        ("sv", "Swedish / Svenska")
    ]
    
    var body: some View {
        Form {
            Section(header: Text("app_language")) {
                Picker("app_language", selection: $lang.currentLocaleCode) {
                    ForEach(options, id: \.code) { opt in
                        Text(opt.label).tag(opt.code)
                    }
                }
                .pickerStyle(.inline)
            }
        }
        .navigationTitle(Text("settings"))
    }
}

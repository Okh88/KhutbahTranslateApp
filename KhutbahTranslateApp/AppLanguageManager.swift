//
//  Untitled.swift
//  KhutbahTranslateApp
//
//  Created by Malmö Yrkehögskolan on 2025-11-06.
//
import SwiftUI

final class AppLanguageManager: ObservableObject { @AppStorage("app_language")
    var currentLocaleCode: String = "en" { didSet { objectWillChange.send()
        
  }
 }
}

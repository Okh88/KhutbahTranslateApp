//
//  TranslatedPageStore.swift
//  KhutbahTranslateApp
//
//  Created by Malmö Yrkehögskolan on 2025-11-06.
//
import Foundationfinal
class TranslatedPageStore: ObservableObject { @Published private(set)
    var arSentences: [String] = [] @Published private(set)
    var enSentences: [String] = [] @Published private(set)
    var svSentences: [String] = []
    
    func append(ar: String?, en: String?, sv: String?) {
        if let a = ar { arSentences.append(a) }
        if let e = en { enSentences.append(e) }
        if let s = sv { svSentences.append(s) }
    }
    
    func clearAll() {
        arSentences.removeAll()
        enSentences.removeAll()
        svSentences.removeAll()
    }
    
    func html(for lang: String) -> String {
        let list: [String]
        switch lang {
        case "ar": list = arSentences
        case "sv": list = svSentences
        default: list = enSentences
        }
        let dir = lang == "ar" ? "rtl" : "ltr"
        let font = lang == "ar" ? "system-ui" : "system-ui"
        let items = list.map { "<p>\($0)</p>" }.joined(separator: "\n")
        return """
        <!doctype html>
        <html lang="\(lang)" dir="\(dir)">
        <head>
          <meta charset="utf-8" />
          <meta http-equiv="refresh" content="2" />
          <meta name="viewport" content="width=device-width, initial-scale=1" />
          <title>Khutbah \(lang.uppercased())</title>
          <style>
            body { font-family: \(font); margin: 24px; line-height: 1.6; background: #0E1116; color: #FAFAFA; }
            p { margin: 0 0 12px 0; font-size: 22px; }
          </style>
        </head>
        <body>
          \(items)
        </body>
        </html>
        """
    }
    
}

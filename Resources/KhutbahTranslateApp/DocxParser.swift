//
//  DocxParser.swift
//  KhutbahTranslateApp
//
//  Created by Malmö Yrkehögskolan on 2025-11-06.
//

import Foundation
import ZIPFoundationenum
DocxParser
{
    static func extractText(from url: URL) throws -> String
    {
        guard let archive = Archive(url: url, accessMode: .read) else { throw NSError(domain: "DocxParser", code: -1, userInfo: [NSLocalizedDescriptionKey: "Cannot open DOCX"]) }
        guard let entry = archive["word/document.xml"] else { throw NSError(domain: "DocxParser", code: -2, userInfo: [NSLocalizedDescriptionKey: "document.xml not found"]) }
        var xmlData = Data() _ = try archive.extract(entry) { data in xmlData.append(data) } return extractTextFromXML(xmlData: xmlData) }
}

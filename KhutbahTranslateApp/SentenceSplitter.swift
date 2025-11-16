//
//  SentenceSplitter.swift
//  KhutbahTranslateApp
//
//  Created by Malmö Yrkehögskolan on 2025-11-06.
//
import Foundationenum
    SentenceSplitter
    { static func split(text: String) -> [String]
        { // naive sentence split for Arabic/Latin punctuation let separators = CharacterSet(charactersIn: ".!؟?؛\n") return text.components(separatedBy: separators) .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) } .filter { !$0.isEmpty } } }




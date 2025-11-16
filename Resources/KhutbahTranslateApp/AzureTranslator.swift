//
//  AzureTranslator.swift
//  KhutbahTranslateApp
//
//  Created by Malmö Yrkehögskolan on 2025-11-06.
//

import Foundation
struct
AzureTranslator
{ static func translate(text: String, to targets: [String])
    async throws -> [String: String]
    {
        guard let url = URL(string: "(AzureConfig.endpointBase)/translate?api-version=3.0" + targets.map { "&to=($0)" }.joined()) else { throw NSError(domain: "AzureTranslator", code: -1, userInfo: [NSLocalizedDescriptionKey: "Bad URL"]) } var request = URLRequest(url: url) request.httpMethod = "POST" request.setValue(AzureConfig.translatorKey, forHTTPHeaderField: "Ocp-Apim-Subscription-Key") request.setValue(AzureConfig.translatorRegion, forHTTPHeaderField: "Ocp-Apim-Subscription-Region") request.setValue("application/json; charset=UTF-8", forHTTPHeaderField: "Content-Type") let body = [[ "Text": text ]] request.httpBody = try JSONSerialization.data(withJSONObject: body, options: [])
    }

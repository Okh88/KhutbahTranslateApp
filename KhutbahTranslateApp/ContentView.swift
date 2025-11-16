//
//  ContentView.swift
//  KhutbahTranslateApp
//
//  Created by Malmö Yrkehögskolan on 2025-11-06.
//

import SwiftUI
import UniformTypeIdentifiersstruct
ContentView:
View { @EnvironmentObject
    var lang: AppLanguageManager
    @EnvironmentObject
    var pages: TranslatedPageStore
    @EnvironmentObject
    var web: WebServerManager
    
    @State private var showImporter = false
    @State private var isTranslatingDoc = false
    @State private var isLive = false
    @StateObject private var speech = SpeechManager()
    
    private let targets = ["ar", "en", "sv"]
    
    var body: some View {
        NavigationView {
            VStack(spacing: 18) {
                Text("app_title")
                    .font(.title)
                    .fontWeight(.semibold)
                
                ServerInfoView()
                
                Button {
                    showImporter = true
                } label: {
                    PrimaryButtonLabel(title: "upload_docx")
                }
                .disabled(isTranslatingDoc || isLive)
                
                Button {
                    toggleLive()
                } label: {
                    PrimaryButtonLabel(title: isLive ? "stop_live" : "start_live")
                }
                .disabled(isTranslatingDoc)
                
                if isTranslatingDoc {
                    ProgressView("translating...")
                }
                if isLive {
                    Text(speech.partialText.isEmpty ? NSLocalizedString("listening", comment: "") : speech.partialText)
                        .font(.body)
                        .lineLimit(3)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                }
                
                Spacer()
            }
            .padding()
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    NavigationLink {
                        SettingsView()
                    } label: {
                        Image(systemName: "gearshape")
                            .font(.title3)
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        pages.clearAll()
                    } label: {
                        Image(systemName: "trash")
                            .foregroundColor(.red)
                    }
                }
            }
            .fileImporter(
                isPresented: $showImporter,
                allowedContentTypes: [UTType(filenameExtension: "docx")!],
                allowsMultipleSelection: false
            ) { result in
                handleDocPick(result: result)
            }
        }
    }
    
    private func handleDocPick(result: Result<[URL], Error>) {
        switch result {
        case .success(let urls):
            guard let url = urls.first else { return }
            isTranslatingDoc = true
            Task {
                await translateDocx(url: url)
                isTranslatingDoc = false
            }
        case .failure:
            break
        }
    }
    
    private func translateDocx(url: URL) async {
        pages.clearAll()
        do {
            let text = try DocxParser.extractText(from: url)
            let sentences = SentenceSplitter.split(text: text)
            for sentence in sentences {
                guard !sentence.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { continue }
                let map = try await AzureTranslator.translate(text: sentence, to: targets)
                await MainActor.run {
                    pages.append(ar: map["ar"], en: map["en"], sv: map["sv"])
                }
            }
        } catch {
            print("Docx translate error: \(error)")
        }
    }
    
    private func toggleLive() {
        if isLive {
            speech.stop()
            isLive = false
        } else {
            pages.clearAll()
            speech.onSentence = { sentence in
                Task {
                    do {
                        let map = try await AzureTranslator.translate(text: sentence, to: targets)
                        await MainActor.run {
                            pages.append(ar: map["ar"], en: map["en"], sv: map["sv"])
                        }
                    } catch {
                        print("Live translate error: \(error)")
                    }
                }
            }
            speech.start()
            isLive = true
        }
    }
}struct PrimaryButtonLabel: View { let title: String var body: some View { HStack(spacing: 8) { Image(systemName: "arrow.right.circle.fill") Text(LocalizedStringKey(title)) } .foregroundColor(.white) .padding(.vertical, 12) .frame(maxWidth: .infinity) .background(Color.accentColor) .cornerRadius(12) } }struct ServerInfoView: View { @EnvironmentObject var web: WebServerManager var body: some View { VStack(alignment: .leading, spacing: 8) { Text("server_info") .font(.headline) if let base = web.baseURL { Text("(base)/ar.html") Text("(base)/en.html") Text("(base)/sv.html") } else { Text("server_starting") } } .frame(maxWidth: .infinity, alignment: .leading) .padding() .background(Color.gray.opacity(0.12)) .cornerRadius(12) } }

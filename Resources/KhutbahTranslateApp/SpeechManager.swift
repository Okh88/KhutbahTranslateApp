//
//  SpeechManager.swift
//  KhutbahTranslateApp
//
//  Created by Malmö Yrkehögskolan on 2025-11-06.
//

import Foundation
import AVFoundation
import Speechfinal

    class SpeechManager: NSObject, ObservableObject { private let audioEngine = AVAudioEngine()
        private var request = SFSpeechAudioBufferRecognitionRequest()
        private var recognizer = SFSpeechRecognizer(locale: Locale(identifier: "ar-SA")) // set to "ar-SA" for khutbah; change if needed private var task: SFSpeechRecognitionTask?
@Published 
        
        
        var partialText: String = ""
        var onSentence: ((String) -> Void)?

func start() {
    SFSpeechRecognizer.requestAuthorization { status in
        DispatchQueue.main.async {
            guard status == .authorized else { return }
            self.beginSession()
        }
    }
}

func stop() {
    audioEngine.stop()
    request.endAudio()
    task?.cancel()
    partialText = ""
}

private func beginSession() {
    do {
        try AVAudioSession.sharedInstance().setCategory(.record, mode: .measurement, options: .duckOthers)
        try AVAudioSession.sharedInstance().setActive(true, options: .notifyOthersOnDeactivation)
    } catch { print("Audio session error: \(error)") }

    request = SFSpeechAudioBufferRecognitionRequest()
    request.shouldReportPartialResults = true

    guard let recognizer, recognizer.isAvailable else { return }

    task = recognizer.recognitionTask(with: request) { [weak self] result, error in
        guard let self else { return }
        if let result = result {
            let text = result.bestTranscription.formattedString
            self.partialText = text
            if self.isSentenceComplete(text) {
                self.onSentence?(text)
                self.partialText = ""
            }
        }
        if error != nil || (result?.isFinal ?? false) {
            self.audioEngine.stop()
            self.audioEngine.inputNode.removeTap(onBus: 0)
        }
    }

    let inputNode = audioEngine.inputNode
    let format = inputNode.outputFormat(forBus: 0)
    inputNode.removeTap(onBus: 0)
    inputNode.installTap(onBus: 0, bufferSize: 1024, format: format) { [weak self] buffer, _ in
        self?.request.append(buffer)
    }
    audioEngine.prepare()
    do { try audioEngine.start() } catch { print("Audio start error: \(error)") }
}

private func isSentenceComplete(_ t: String) -> Bool {
    let trimmed = t.trimmingCharacters(in: .whitespacesAndNewlines)
    if trimmed.isEmpty { return false }
    let punct: [Character] = [".", "!", "?", "،", "؛", "؛"]
    return punct.contains(trimmed.last ?? " ")
}
}

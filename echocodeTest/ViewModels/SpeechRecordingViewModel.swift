//
//  SpeechRecordingViewModel.swift
//  echocodeTest
//
//  Created by Vlady Todorchuk on 30.05.2025.
//

import AVFoundation
import Foundation
import Observation
import Speech

@MainActor
@Observable
final class SpeechRecordingViewModel {
    private let audioEngine = AVAudioEngine()
    private var recognitionRequest: SFSpeechAudioBufferRecognitionRequest?
    private var recognitionTask: SFSpeechRecognitionTask?
    private let speechRecognizer = SFSpeechRecognizer()
    private var processingTask: Task<Void, Never>?

    var transcribedText = ""
    var isRecording = false
    var isProcessing = false
    var isRecordingFinished = false
    var waveformLevels: [Float] = Array(repeating: 0.2, count: 20)
    var audioLevel: Float = 0.0

    var errorMessage: String?
    var isPermissionAlertPresented = false

    func startTranscribing() {
        Task {
            let speechStatus = await Self.requestSpeechAuthorization()
            let micGranted = await AVAudioApplication.requestRecordPermission()

            guard speechStatus == .authorized, micGranted else {
                errorMessage = "Microphone and Speech Recognition permissions are required to translate."
                isPermissionAlertPresented = true
                return
            }

            startRecording()
        }
    }

    func stopTranscribing() {
        tearDownAudioPipeline()
        isRecording = false
        isProcessing = true

        processingTask?.cancel()
        processingTask = Task { [weak self] in
            try? await Task.sleep(for: .milliseconds(900))
            guard let self, !Task.isCancelled else { return }
            self.isProcessing = false
            self.isRecordingFinished = true
        }
    }

    func reloadRecording() {
        processingTask?.cancel()
        tearDownAudioPipeline()
        isRecording = false
        isProcessing = false
        isRecordingFinished = false
        transcribedText = ""
        waveformLevels = Array(repeating: 0.2, count: 20)
        audioLevel = 0.0
    }

    private func startRecording() {
        if audioEngine.isRunning {
            stopTranscribing()
            return
        }

        do {
            errorMessage = nil
            transcribedText = ""

            let request = SFSpeechAudioBufferRecognitionRequest()
            request.shouldReportPartialResults = true
            recognitionRequest = request

            let audioSession = AVAudioSession.sharedInstance()
            try audioSession.setCategory(.record, mode: .measurement, options: .duckOthers)
            try audioSession.setActive(true, options: .notifyOthersOnDeactivation)

            let inputNode = audioEngine.inputNode
            let recordingFormat = inputNode.outputFormat(forBus: 0)

            inputNode.removeTap(onBus: 0)
            inputNode.installTap(onBus: 0, bufferSize: 1024, format: recordingFormat) { [weak self] buffer, _ in
                request.append(buffer)

                guard let channelData = buffer.floatChannelData?[0], buffer.frameLength > 0 else { return }
                let samples = UnsafeBufferPointer(start: channelData, count: Int(buffer.frameLength))
                var sumOfSquares: Float = 0
                for sample in samples {
                    sumOfSquares += sample * sample
                }
                let rms = sqrt(sumOfSquares / Float(buffer.frameLength))
                let level = min(max(rms * 20, 0), 1)

                Task { @MainActor [weak self] in
                    self?.updateAudioLevel(level)
                }
            }

            recognitionTask = speechRecognizer?.recognitionTask(with: request) { [weak self] result, error in
                let latestText = result?.bestTranscription.formattedString
                let shouldStop = (error != nil) || (result?.isFinal ?? false)

                Task { @MainActor [weak self] in
                    guard let self else { return }
                    if let latestText {
                        self.transcribedText = latestText
                    }
                    if shouldStop, self.isRecording {
                        self.tearDownAudioPipeline()
                        self.isRecording = false
                    }
                }
            }

            audioEngine.prepare()
            try audioEngine.start()
            isRecording = true
        } catch {
            tearDownAudioPipeline()
            errorMessage = "Failed to start recording: \(error.localizedDescription)"
            isPermissionAlertPresented = true
        }
    }

    private func updateAudioLevel(_ level: Float) {
        audioLevel = level
        if !waveformLevels.isEmpty {
            waveformLevels.removeFirst()
        }
        waveformLevels.append(level)
    }

    private func tearDownAudioPipeline() {
        if audioEngine.isRunning {
            audioEngine.stop()
        }
        audioEngine.inputNode.removeTap(onBus: 0)
        recognitionRequest?.endAudio()
        recognitionTask?.cancel()
        recognitionRequest = nil
        recognitionTask = nil
        try? AVAudioSession.sharedInstance().setActive(false, options: .notifyOthersOnDeactivation)
    }

    private nonisolated static func requestSpeechAuthorization() async -> SFSpeechRecognizerAuthorizationStatus {
        await withCheckedContinuation { continuation in
            SFSpeechRecognizer.requestAuthorization { status in
                continuation.resume(returning: status)
            }
        }
    }
}

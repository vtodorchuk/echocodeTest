# Pet Translator (echocodeTest)

A playful iOS **Human ⇄ Pet Translator** app built with **SwiftUI**, **AVFoundation (`AVAudioEngine`)**, **Speech (`SFSpeechRecognizer`)**, and **Observation (`@Observable`)**.

## Screenshots

<table>
  <tr>
    <td><img src="https://github.com/user-attachments/assets/1360db55-5b4d-4f26-99b4-121cbbc89559"/></td>
    <td><img src="https://github.com/user-attachments/assets/0b0c41d8-2c88-49a1-adf0-0791975e665d"/></td>
    <td><img src="https://github.com/user-attachments/assets/bef6f472-60e4-4636-858a-482dcafa16c7"/></td>
    <td><img src="https://github.com/user-attachments/assets/313d4a34-1497-4cac-96d9-89777a0d33a5"/></td>
  </tr>
  <tr>
    <td><img src="https://github.com/user-attachments/assets/25781a1e-2f95-433d-b663-91c2f6ddb4a2"/></td>
    <td><img src="https://github.com/user-attachments/assets/336e4866-af67-47c9-aade-4713c1fc0d74"/></td>
    <td><img src="https://github.com/user-attachments/assets/b270da4b-ec0d-4399-988e-1019dc3c9922"/></td>
  </tr>
</table>

## Features

- **Real-Time Audio Recording & Equalizer:** Captures live microphone audio via `AVAudioEngine` input tap, calculates RMS amplitude on the audio buffer, and drives an animated multi-bar waveform equalizer (`EqualizerView`).
- **Live Speech Recognition:** Streams audio buffers into `SFSpeechAudioBufferRecognitionRequest` (`SFSpeechRecognizer`) to transcribe voice input and display it in a custom speech-bubble result card (`MessageView` + `TriangleTail` `Shape`).
- **Pet & Direction Switching:** Switch between **Dog** and **Cat** themes and toggle translation direction (`HUMAN ⇄ PET`) with smooth SwiftUI animations.
- **Custom Floating Tab Bar & Settings:** Custom floating tab switcher (`Translator` / `Clicker` settings) with native `ShareLink` and permission recovery alerts (`Open Settings`).

## Tech Stack & Architecture

- **UI:** SwiftUI (iOS 18.2+), custom `Shape` (`TriangleTail`), animated equalizer components
- **Architecture & State:** MVVM with `@MainActor` `@Observable` view models (`SpeechRecordingViewModel`, `PetsViewModel`) injected via `@Environment`
- **Audio & Speech:** `AVFoundation` (`AVAudioEngine`, `AVAudioSession`, `AVAudioApplication`) and `Speech` (`SFSpeechRecognizer`) using Swift Concurrency (`async/await`, `withCheckedContinuation`, structured task cancellation, and safe audio-tap teardown)

## Getting Started

1. Clone the repository and open `echocodeTest.xcodeproj` in Xcode.
2. Select a physical iOS 18.2+ device (recommended for live microphone and speech recognition) or simulator and press `⌘R`.
3. Grant **Microphone** and **Speech Recognition** permissions when prompted.

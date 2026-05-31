import Combine
import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            TimerView()
                .tabItem {
                    Label("Timer", systemImage: "timer")
                }
            Text("Syllabus")
                .tabItem {
                    Label("Syllabus", systemImage: "book")
                }
            Text("Goals")
                .tabItem {
                    Label("Goals", systemImage: "checkmark.circle")
                }
            Text("Notes")
                .tabItem {
                    Label("Notes", systemImage: "note.text")
                }
        }
    }
}

import SwiftUI

struct TimerView: View {
    @State private var timeRemaining = 25 * 60
    @State private var isRunning = false
    @State private var focusMinutes = 25
    @State private var breakMinutes = 5
    @State private var showSettings = false
    @State private var isBreak = false
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                Text(isBreak ? "☕ Break Time" : "⏱️ Focus Time")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text(timeString(timeRemaining))
                    .font(.system(size: 80, weight: .thin, design: .monospaced))
                    .foregroundColor(isBreak ? .green : .blue)
                
                HStack(spacing: 20) {
                    Button(isRunning ? "Pause" : "Start") {
                        isRunning.toggle()
                    }
                    .font(.title2)
                    .padding()
                    .background(isRunning ? Color.orange : Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    
                    Button("Reset") {
                        isRunning = false
                        isBreak = false
                        timeRemaining = focusMinutes * 60
                    }
                    .font(.title2)
                    .padding()
                    .background(Color.red)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                
                HStack(spacing: 20) {
                    VStack {
                        Text("Focus")
                            .font(.caption)
                            .foregroundColor(.gray)
                        Text("\(focusMinutes) min")
                            .fontWeight(.bold)
                    }
                    VStack {
                        Text("Break")
                            .font(.caption)
                            .foregroundColor(.gray)
                        Text("\(breakMinutes) min")
                            .fontWeight(.bold)
                    }
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
            }
            .padding()
            .navigationTitle("Timer")
            .toolbar {
                Button("Settings") {
                    showSettings = true
                }
            }
            .sheet(isPresented: $showSettings) {
                TimerSettingsView(focusMinutes: $focusMinutes, breakMinutes: $breakMinutes)
                    .onDisappear {
                        isRunning = false
                        isBreak = false
                        timeRemaining = focusMinutes * 60
                    }
            }
        }
        .onReceive(timer) { _ in
            if isRunning && timeRemaining > 0 {
                timeRemaining -= 1
            } else if isRunning && timeRemaining == 0 {
                isBreak.toggle()
                timeRemaining = isBreak ? breakMinutes * 60 : focusMinutes * 60
            }
        }
    }
    
    func timeString(_ seconds: Int) -> String {
        let m = seconds / 60
        let s = seconds % 60
        return String(format: "%02d:%02d", m, s)
    }
}

struct TimerSettingsView: View {
    @Binding var focusMinutes: Int
    @Binding var breakMinutes: Int
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            Form {
                Section("Focus Duration") {
                    Stepper("\(focusMinutes) minutes", value: $focusMinutes, in: 1...60)
                }
                Section("Break Duration") {
                    Stepper("\(breakMinutes) minutes", value: $breakMinutes, in: 1...30)
                }
            }
            .navigationTitle("Timer Settings")
            .toolbar {
                Button("Done") {
                    dismiss()
                }
            }
        }
    }
}

#Preview {
    TimerView()
}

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

struct TimerView: View {
    @State private var timeRemaining = 25 * 60
    @State private var isRunning = false
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        VStack(spacing: 30) {
            Text("⏱️ Pomodoro Timer")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text(timeString(timeRemaining))
                .font(.system(size: 80, weight: .thin, design: .monospaced))
            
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
                    timeRemaining = 25 * 60
                }
                .font(.title2)
                .padding()
                .background(Color.red)
                .foregroundColor(.white)
                .cornerRadius(12)
            }
        }
        .onReceive(timer) { _ in
            if isRunning && timeRemaining > 0 {
                timeRemaining -= 1
            } else if timeRemaining == 0 {
                isRunning = false
            }
        }
    }
    
    func timeString(_ seconds: Int) -> String {
        let m = seconds / 60
        let s = seconds % 60
        return String(format: "%02d:%02d", m, s)
    }
}

#Preview {
    ContentView()
}

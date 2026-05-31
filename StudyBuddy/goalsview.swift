import SwiftUI

struct Goal: Identifiable {
    let id = UUID()
    var title: String
    var isCompleted: Bool = false
}

struct GoalsView: View {
    @State private var goals: [Goal] = [
        Goal(title: "Study for 2 hours"),
        Goal(title: "Review notes"),
        Goal(title: "Complete homework")
    ]
    @State private var newGoal = ""
    
    var body: some View {
        NavigationView {
            VStack {
                HStack {
                    TextField("Add goal...", text: $newGoal)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    Button("Add") {
                        if !newGoal.isEmpty {
                            goals.append(Goal(title: newGoal))
                            newGoal = ""
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 8)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
                }
                .padding()
                
                List {
                    ForEach($goals) { $goal in
                        HStack {
                            Image(systemName: goal.isCompleted ? "checkmark.circle.fill" : "circle")
                                .foregroundColor(goal.isCompleted ? .green : .gray)
                                .onTapGesture {
                                    goal.isCompleted.toggle()
                                }
                            Text(goal.title)
                                .strikethrough(goal.isCompleted)
                                .foregroundColor(goal.isCompleted ? .gray : .primary)
                        }
                    }
                    .onDelete { goals.remove(atOffsets: $0) }
                }
            }
            .navigationTitle("🎯 Daily Goals")
        }
    }
}

#Preview {
    GoalsView()
}


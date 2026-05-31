import SwiftUI

struct SyllabusView: View {
    @State private var subjects: [String] = ["Maths", "Science", "English"]
    @State private var newSubject = ""
    
    var body: some View {
        NavigationView {
            VStack {
                HStack {
                    TextField("Add subject...", text: $newSubject)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    Button("Add") {
                        if !newSubject.isEmpty {
                            subjects.append(newSubject)
                            newSubject = ""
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
                    ForEach(subjects, id: \.self) { subject in
                        Text(subject)
                    }
                    .onDelete { subjects.remove(atOffsets: $0) }
                }
            }
            .navigationTitle("📋 Syllabus")
        }
    }
}

#Preview {
    SyllabusView()
}

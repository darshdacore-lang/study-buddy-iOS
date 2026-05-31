import SwiftUI

struct Note: Identifiable {
    let id = UUID()
    var title: String
    var content: String
}

struct NotesView: View {
    @State private var notes: [Note] = []
    @State private var newTitle = ""
    @State private var newContent = ""
    
    var body: some View {
        NavigationView {
            VStack {
                VStack(spacing: 8) {
                    TextField("Note title...", text: $newTitle)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    TextField("Note content...", text: $newContent)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    Button("Add Note") {
                        if !newTitle.isEmpty {
                            notes.append(Note(title: newTitle, content: newContent))
                            newTitle = ""
                            newContent = ""
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
                }
                .padding()
                
                List {
                    ForEach(notes) { note in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(note.title)
                                .fontWeight(.bold)
                            Text(note.content)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                    }
                    .onDelete { notes.remove(atOffsets: $0) }
                }
            }
            .navigationTitle("📝 Notes")
        }
    }
}

#Preview {
    NotesView()
}

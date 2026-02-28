import SwiftUI

struct EntryView: View {
    
    @EnvironmentObject var viewModel: JournalViewModel
    @Environment(\.dismiss) private var dismiss
    
    @State private var text = ""
    
    var body: some View {
        NavigationStack {
            ZStack {
                DS.background.ignoresSafeArea()
                
                VStack {
                    TextEditor(text: $text)
                        .padding()
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .padding()
                    
                    Spacer()
                    
                    Button {
                        guard !text.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                        viewModel.addEntry(text: text)
                        dismiss()
                    } label: {
                        Text("Save Reflection ✨")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(DS.primaryGradient)
                            .clipShape(Capsule())
                    }
                    .padding()
                }
            }
            .navigationTitle("New Entry")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

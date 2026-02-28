import SwiftUI

struct LibraryView: View {
    
    @EnvironmentObject var viewModel: JournalViewModel
    @State private var searchText = ""
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.96, green: 0.94, blue: 0.92),
                    Color(red: 0.93, green: 0.91, blue: 0.89)
                ],
                startPoint: .top,
                endPoint: .bottom
            ).ignoresSafeArea()
            
            VStack {
                TextField("Search reflections...", text: $searchText)
                    .padding()
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 24))
                    .shadow(color: .black.opacity(0.05), radius: 8, y: 6)
                    .padding(.horizontal, 24)
                    .padding(.top, 30)
                
                ScrollView {
                    VStack(spacing: 16) {
                        ForEach(filteredEntries) { entry in
                            EntryRowView(entry: entry)
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 16)
                }
            }
        }
        .navigationTitle("Reflection Archive")
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Reflection Archive")
                    .font(DS.Typography.serif(20, weight: .semibold))
            }
        }
    }
    
    private var filteredEntries: [JournalEntry] {
        if searchText.isEmpty {
            return viewModel.entries.reversed()
        } else {
            return viewModel.entries.filter {
                $0.text.lowercased().contains(searchText.lowercased())
            }
        }
    }
}
#Preview {
    LibraryView()
        .environmentObject(JournalViewModel())
}

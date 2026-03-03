//
//  ContentView.swift
//  project3
//
//  Created by Kyle Bublic on 2/25/26.
//

import SwiftUI

struct ContentView: View {

    @State private var isEditing = false
    // TODO: Add an @State property to hold a RemindersPage struct DONE
    @State private var page = RemindersPage(
        title: "New Reminder",
        items: [],
        color: .blue
    )
    
    struct Reminder: Identifiable, Equatable {
        let id = UUID()
        var title: String
        var isCompleted: Bool
    }
    
    private func addItem() {
        page.items.append(
            Reminder(title: page.title, isCompleted: false)
        )
    }

    struct RemindersPage {
        var title: String
        var items: [Reminder]
        var color: Color
    }

    var body: some View {
        
        ZStack {
            LinearGradient(
                colors: [.yellow,.orange],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            VStack {
                // TODO: Add header view DONE
                Text("Reminders")
                    .font(.system(size: 40))
                    .fontWeight(.bold)
                
                List {
                    // TODO: Loop through the page's reminders using ForEach DONE
                    ForEach($page.items) { $reminder in
                        // TODO: Display each reminder row DONE
                        HStack {
                            Text(reminder.title)
                                .font(.system(size: 25))
                                .bold()
                            Spacer()
                            Button {
                                reminder.isCompleted.toggle()
                            } label: {
                                Image(systemName:
                                        reminder.isCompleted
                                      ? "checkmark.circle.fill"
                                      : "circle")
                            }
                        }
                        .listRowBackground(        RoundedRectangle(cornerRadius: 15).fill(.ultraThinMaterial))
                        .foregroundStyle(page.color)
                      
                    }
                    .onDelete { indexSet in
                        page.items.remove(atOffsets: indexSet)
                    }
                }
                
                .overlay{
                    if page.items.isEmpty{
                        Text("Nothing Here Yet")
                            .font(.system(size:60))
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)
                            .padding(40)
                            .glassEffect(.regular)
                        
                        
                    }
                    
                    
                }
                .listStyle(.plain)
                
                // TODO: Add footer view DONE
                
                Button {
                    isEditing = true
                } label: {
                    HStack {
                        Image(systemName: "plus.app.fill")
                            .font(.system(size: 25))
                        Text("Add")
                            .font(.system(size: 25))
                    }
                    
                
                }
            }
            .padding()
            .sheet(isPresented: $isEditing) {
                // TODO: Add remaining binding
                EditSheet(title: $page.title, selectedColor: $page.color, isEditing: $isEditing, addItem: addItem)
            }
        }
        
    }
}
#Preview {
    ContentView()
}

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
        var description: String
        var isCompleted: Bool
        var date: Date
        var color: Color
    }
    
    private func addItem() {
        page.items.append(
            Reminder(title: page.title,description:"New Description", isCompleted: false, date: Date(), color:page.color)
        )
    }
    
    struct RemindersPage {
        var title: String
        var items: [Reminder]
        var color: Color
    }
    
    var body: some View {
        NavigationStack {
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
                            NavigationLink {
                                ReminderDetailView(title: $reminder.title, description: $reminder.description, date: $reminder.date, isComplete:$reminder.isCompleted)
                            } label: {
                                // TODO: Display each reminder row DONE
                                HStack {
                                    VStack (alignment: .leading){
                                        Text(reminder.title)
                                            .font(.system(size: 25))
                                            .bold()
                                        Text(reminder.description)
                                            .font(.subheadline)
                                            .foregroundColor(.secondary)
                                        Text(reminder.date.formatted(date: .abbreviated, time: .shortened))
                                            .font(.caption)
                                        .foregroundColor(.secondary) }
                                    .foregroundStyle(reminder.color)
                                    Spacer()
                                    Button {
                                        reminder.isCompleted.toggle()
                        } label: {
                                Image(systemName:reminder.isCompleted ? "checkmark.circle.fill":"circle")
                                .foregroundColor(.blue)
                    
                                        
                                    }
                                   
                                }
                                
                            }
                            .listRowBackground(RoundedRectangle(cornerRadius: 15).fill(.ultraThinMaterial))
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
}
#Preview {
    ContentView()
}

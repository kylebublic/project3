//
//  ReminderDetailView.swift
//  project3
//
//  Created by Kyle Bublic on 3/7/26.
//

import SwiftUI

struct ReminderDetailView: View {
    // TODO: Fill in necessary bindings (Hint: you need 4) DONE
    @State private var isEditing = false
    @Binding var title: String
    @Binding var description: String
    @Binding var date: Date
    @Binding var isComplete: Bool
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.yellow,.orange],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            // TODO: Recreate the view in the write-up video
            VStack(alignment: .leading, spacing: 20) {
                
                Text("Title")
                    .font(.headline)
                TextField("Title", text: $title)
                    .textFieldStyle(.roundedBorder)
                
                Text("Description")
                    .font(.headline)
                TextField("Description", text: $description, axis: .vertical)
                    .textFieldStyle(.roundedBorder)
                
                Text("Date")
                    .font(.headline)
                DatePicker("", selection: $date, displayedComponents: [.date, .hourAndMinute])
                
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 15)
                    .fill(.ultraThinMaterial)
            )
            .padding()
            .frame(maxHeight: .infinity, alignment: .top)
            
                .navigationTitle("Edit Reminder")
                .font(.headline)
            
        }
    }
}
    
        // TODO: Add Toolbar for Todo Info I wanted to get rid of this, not sure if I misunderstood but it seemed like a redundant sheet
          
            //TODO: Add NavigationTitle DONE



#Preview {
    // TODO: Create necessary @State properties to pass into preview (Hint: use @Previewable) DONE
    @Previewable @State var title: String = "New Reminder"
    @Previewable @State var description: String = "Add Description"
    @Previewable @State var date: Date = Date()
    @Previewable @State var isComplete: Bool = false

    NavigationStack {
        ReminderDetailView(title: $title, description: $description, date: $date, isComplete: $isComplete)
    }
}

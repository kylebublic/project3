//
//  EditSheet.swift
//  project3
//
//  Created by Kyle Bublic on 2/25/26.
//
import SwiftUI

struct EditSheet: View {
    // TODO: Add title binding DONE
    @Binding var title: String
    @Binding var selectedColor: Color
    @Binding var isEditing: Bool
    var addItem: () -> Void
    
    
    
    var body: some View {
            VStack(spacing: 20) {
                // TODO: Add list.bullet.circle.fill icon and TextField DONE
                HStack {
                    Image(systemName: "list.bullet.circle.fill")
                        .font(.system(size:35))
                    TextField("List Title", text: $title)
                        .padding()
                        .textFieldStyle(.roundedBorder)
                        .font(.title)
                        .bold()
                }
             
                
                ColorChooser(selectedColor: $selectedColor)
                
                Spacer()
                   
            }
            .foregroundStyle(selectedColor)
            .padding()
            
            Button{
                addItem()
                isEditing = false
            } label: {
                HStack {
                    Image(systemName: "plus.app.fill")
                        .font(.system(size: 25))
                    Text("Add")
                        .font(.system(size: 25))
                    
                }
            }
        }
  
        
    }


#Preview {
    @Previewable @State var title: String = "New Reminder"
    @Previewable @State var selectedColor: Color = .red
    @Previewable @State var isEditing: Bool = true

    EditSheet(title: $title, selectedColor: $selectedColor, isEditing: $isEditing, addItem: {})
}

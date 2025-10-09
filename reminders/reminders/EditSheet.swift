//
//  EditSheet.swift
//  reminders
//
//  Created by Alexandra Marum on 10/6/25.
//

import SwiftUI

struct EditSheet: View {
    @Binding var selectedColor: Color
    @Binding var name: String
    
    var colors: [Color] = [.red, .orange, .yellow, .green, .blue, .purple, .brown]
    
    let columns = [ GridItem(.adaptive(minimum: 50)) ]
    
    var body: some View {
        VStack(spacing: 20) {
            Text("List Info")
                .font(.title3)
                .bold()
                .padding(.top)
            
            VStack(spacing: 10) {
                Image(systemName: "list.bullet.circle.fill")
                    .font(.system(size: 90))
                    .foregroundColor(selectedColor)
                
                TextField("List Name", text: $name)
                    .padding()
                    .background(Color.secondary.opacity(0.15), in: RoundedRectangle(cornerRadius: 16))
                    .bold()
            }
            .padding()
            .background(Color.secondary.opacity(0.15), in: RoundedRectangle(cornerRadius: 16))
            
            LazyVGrid(columns: columns, spacing: 15) {
                ForEach(colors, id: \.self) { color in
                    Button {
                        selectedColor = color
                    } label: {
                        color
                            .frame(width: 50, height: 50)
                            .clipShape(Circle())
                            .overlay(
                                Circle()
                                    .stroke(selectedColor == color ? Color.white : Color.clear, lineWidth: 3)
                            )
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.secondary.opacity(0.15), in: RoundedRectangle(cornerRadius: 16))
            
            Spacer()
        }
        .padding()
        .foregroundColor(selectedColor)
    }
}

#Preview {
    @Previewable @State var color: Color = .yellow
    
    EditSheet(selectedColor: $color, name: .constant("Todo"))
        .preferredColorScheme(.dark)
}

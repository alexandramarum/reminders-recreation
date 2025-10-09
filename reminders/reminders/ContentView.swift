//
//  ContentView.swift
//  reminders
//
//  Created by Alexandra Marum on 10/6/25.
//

import SwiftUI

struct ContentView: View {
    @State var isEditing: Bool = false
    @State var page: RemindersPage = RemindersPage(
        title: "Todo List",
        items: [],
        color: .yellow)
    
    var body: some View {
        VStack(alignment: .leading) {
            header
            
            list
            
            footer
        }
        .sheet(isPresented: $isEditing) {
            EditSheet(selectedColor: $page.color, name: $page.title)
        }
        .padding()
        .foregroundStyle(page.color)
    }
    
    var header: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(page.title)
                .font(.system(size: 35))
            
            Spacer()
            
            Button {
                isEditing.toggle()
            } label: {
                Image(systemName: "info.circle")
            }
            
        }
        .bold()
    }
    
    var list: some View {
        List {
            ForEach($page.items) { $item in
                HStack(spacing: 15) {
                    Button {
                        item.isCompleted.toggle()
                    } label: {
                        Image(systemName: item.isCompleted ? "circle.fill" : "circle")
                            .font(.title2)
                    }
                    
                    TextField(text: $item.title) {
                        Text(item.title)
                    }
                    .foregroundStyle(Color.primary)
                    .opacity(item.isCompleted ? 0.4 : 1)
                }
            }
            .onDelete { indexSet in
                page.items.remove(atOffsets: indexSet)
            }
        }
        .listStyle(.plain)
    }
    
    var footer: some View {
        HStack {
            Spacer()
            Button {
                page.items.append(Reminder(title: ""))
            } label: {
                Image(systemName: "plus.circle.fill")
                    .font(.largeTitle)
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
        .preferredColorScheme(.dark)
}

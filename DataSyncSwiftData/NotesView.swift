//
//  NotesView.swift
//  DataSyncSwiftData
//
//  Created by Rajesh Mani on 31/12/25.
//
import SwiftUI
import Combine
import SwiftData

struct NotesView: View {

    @StateObject var viewModel: NotesViewModel
    @State private var text = ""

    var body: some View {
        VStack {
            HStack {
                TextField("New note", text: $text)
                Button("Add") {
                    viewModel.addNote(title: text)
                    text = ""
                }
            }
            .padding()

            List(viewModel.notes) { note in
                HStack {
                    Text(note.title)
                    if note.isDirty {
                        Spacer()
                        Image(systemName: "icloud.slash")
                    }
                }
            }

            Button("Sync Now") {
                viewModel.sync()
            }
            .padding()
        }
        .onAppear {
            viewModel.load()
        }
    }
}

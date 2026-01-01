//
//  OfflineSyncApp.swift
//  DataSyncSwiftData
//
//  Created by Rajesh Mani on 31/12/25.
//
import SwiftData
import SwiftUI
import Foundation

@main
struct DataSyncSwiftDataApp: App {

    let container = try! ModelContainer(for: NoteModel.self)

    var body: some Scene {
        WindowGroup {
            let context = container.mainContext
            let repo = SwiftDataNotesRepository(context: context)
            let sync = NotesSyncEngine(repository: repo)
            let vm = NotesViewModel(repository: repo, syncEngine: sync)

            NotesView(viewModel: vm)
        }
    }
}

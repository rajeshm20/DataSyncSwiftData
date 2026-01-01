//
//  NotesViewModel.swift
//  DataSyncSwiftData
//
//  Created by Rajesh Mani on 31/12/25.
//


import SwiftUI
import Foundation
import Combine

@MainActor
final class NotesViewModel: ObservableObject {

    @Published var notes: [NoteEntity] = []

    private let repository: NotesRepository
    private let syncEngine: NotesSyncEngine

    init(repository: NotesRepository, syncEngine: NotesSyncEngine) {
        self.repository = repository
        self.syncEngine = syncEngine
    }

    func load() {
        do {
            notes = try repository.fetchNotes()
        } catch {
            print(error)
        }
    }

    func addNote(title: String) {
        do {
            try repository.saveNote(title: title)
            load()
        } catch {
            print(error)
        }
    }

    func sync() {
        Task {
            await syncEngine.syncIfNeeded()
            load()
        }
    }
}

//
//  NotesSyncEngine.swift
//  DataSyncSwiftData
//
//  Created by Rajesh Mani on 31/12/25.
//
import Foundation
import SwiftData
import Combine

@MainActor
final class NotesSyncEngine {

    private let repository: SwiftDataNotesRepository

    init(repository: SwiftDataNotesRepository) {
        self.repository = repository
    }

    func syncIfNeeded() async {
        do {
            let dirtyNotes = try repository.fetchDirtyNotes()

            for note in dirtyNotes {
                let entity = note.toEntity()
                try await NotesAPI.sync(note: entity)
                try repository.markSynced(note)
            }
        } catch {
            print("Sync failed:", error)
        }
    }
}

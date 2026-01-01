//
//  SwiftDataNotesRepository.swift
//  DataSyncSwiftData
//
//  Created by Rajesh Mani on 31/12/25.
//


import SwiftData
import Foundation

@MainActor
final class SwiftDataNotesRepository: NotesRepository {

    private let context: ModelContext

    init(context: ModelContext) {
        self.context = context
    }

    func fetchNotes() throws -> [NoteEntity] {
        let descriptor = FetchDescriptor<NoteModel>(
            sortBy: [SortDescriptor(\.updatedAt, order: .reverse)]
        )
        return try context.fetch(descriptor).map { $0.toEntity() }
    }

    func saveNote(title: String) throws {
        let note = NoteModel(title: title)
        context.insert(note)
        try context.save()
    }

    func fetchDirtyNotes() throws -> [NoteModel] {
        let predicate = #Predicate<NoteModel> { $0.isDirty }
        let descriptor = FetchDescriptor(predicate: predicate)
        return try context.fetch(descriptor)
    }

    func markSynced(_ note: NoteModel) throws {
        note.isDirty = false
        try context.save()
    }
}

//
//  NotesRepository.swift
//  DataSyncSwiftData
//
//  Created by Rajesh Mani on 31/12/25.
//


protocol NotesRepository {
    func fetchNotes() throws -> [NoteEntity]
    func saveNote(title: String) throws
    func fetchDirtyNotes() throws -> [NoteModel]
    func markSynced(_ note: NoteModel) throws
}
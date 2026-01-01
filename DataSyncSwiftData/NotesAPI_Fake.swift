//
//  NotesAPI.swift
//  DataSyncSwiftData
//
//  Created by Rajesh Mani on 31/12/25.
//


struct NotesAPI {

    static func sync(note: NoteEntity) async throws {
        try await Task.sleep(nanoseconds: 500_000_000)
        // pretend server accepted data
    }
}
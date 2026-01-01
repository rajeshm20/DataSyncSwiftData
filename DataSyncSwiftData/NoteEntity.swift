//
//  NoteEntity.swift
//  DataSyncSwiftData
//
//  Created by Rajesh Mani on 31/12/25.
//
import Foundation

struct NoteEntity: Identifiable, Equatable {
    let id: UUID
    let title: String
    let updatedAt: Date
    let isDirty: Bool   // needs sync
}

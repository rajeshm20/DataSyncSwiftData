//
//  NoteModel.swift
//  DataSyncSwiftData
//
//  Created by Rajesh Mani on 31/12/25.
//


import SwiftData
import Foundation

@Model
final class NoteModel {

    var id: UUID
    var title: String
    var updatedAt: Date
    var isDirty: Bool

    init(
        id: UUID = UUID(),
        title: String,
        updatedAt: Date = .now,
        isDirty: Bool = true
    ) {
        self.id = id
        self.title = title
        self.updatedAt = updatedAt
        self.isDirty = isDirty
    }
}

extension NoteModel {
    func toEntity() -> NoteEntity {
        NoteEntity(
            id: id,
            title: title,
            updatedAt: updatedAt,
            isDirty: isDirty
        )
    }

    func update(from entity: NoteEntity) {
        title = entity.title
        updatedAt = entity.updatedAt
        isDirty = entity.isDirty
    }
}

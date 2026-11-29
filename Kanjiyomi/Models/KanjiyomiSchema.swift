//
//  KanjiyomiSchema.swift
//  Kanjiyomi
//

import SwiftData

/// The store as first shipped. Pinned so a later model change can be written as a new
/// version plus a migration stage instead of silently failing to open existing stores.
enum KanjiyomiSchemaV1: VersionedSchema {
    static let versionIdentifier = Schema.Version(1, 0, 0)

    static var models: [any PersistentModel.Type] {
        [VocabWord.self, WordCache.self, ScanRecord.self, UserKanjiPattern.self, QuizAttempt.self]
    }
}

enum KanjiyomiMigrationPlan: SchemaMigrationPlan {
    static var schemas: [any VersionedSchema.Type] { [KanjiyomiSchemaV1.self] }
    /// Empty until a V2 exists. Add the V2 schema above and a stage here together.
    static var stages: [MigrationStage] { [] }
}

extension ModelContainer {
    static func kanjiyomi(_ configuration: ModelConfiguration) throws -> ModelContainer {
        try ModelContainer(
            for: Schema(versionedSchema: KanjiyomiSchemaV1.self),
            migrationPlan: KanjiyomiMigrationPlan.self,
            configurations: [configuration]
        )
    }
}

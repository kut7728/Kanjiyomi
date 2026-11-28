//
//  SchemaMigrationTests.swift
//  KanjiyomiTests
//

import Foundation
import SwiftData
import Testing
@testable import Kanjiyomi

@MainActor
struct SchemaMigrationTests {
    /// Stores written before the schema was versioned must open under the migration plan
    /// with their rows intact.
    @Test func versionedContainerOpensAnUnversionedStoreWithItsData() throws {
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: directory) }
        let url = directory.appendingPathComponent("default.store")

        do {
            let legacy = try ModelContainer(
                for: Schema(KanjiyomiSchemaV1.models),
                configurations: ModelConfiguration(url: url)
            )
            let context = ModelContext(legacy)
            context.insert(VocabWord(surface: "半額", lemma: "半額", reading: "はんがく", hangul: "한가쿠", meaningKO: "반값"))
            try context.save()
        }

        let versioned = try ModelContainer.kanjiyomi(ModelConfiguration(url: url))
        let words = try ModelContext(versioned).fetch(FetchDescriptor<VocabWord>())
        #expect(words.count == 1)
        #expect(words.first?.surface == "半額")
        #expect(words.first?.meaningKO == "반값")
    }

    @Test func planListsEveryModelOnce() {
        let names = KanjiyomiSchemaV1.models.map { String(describing: $0) }
        #expect(Set(names).count == names.count)
        #expect(Set(names) == ["VocabWord", "WordCache", "ScanRecord", "UserKanjiPattern", "QuizAttempt"])
        #expect(KanjiyomiMigrationPlan.schemas.count == 1)
    }
}

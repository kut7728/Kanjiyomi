//
//  SheetDragTests.swift
//  KanjiyomiTests
//

import CoreGraphics
import Testing
@testable import Kanjiyomi

struct SheetDragTests {
    /// With no drag in flight the sheet sits exactly where its state says. A cancelled drag
    /// lands here too, so it can never leave the sheet stuck part way.
    @Test func restsAtItsStateWithoutADrag() {
        #expect(SheetDrag.height(isExpanded: true, translation: nil, collapsed: 300, expanded: 800) == 800)
        #expect(SheetDrag.height(isExpanded: false, translation: nil, collapsed: 300, expanded: 800) == 300)
    }

    @Test func followsTheFingerWithinItsBounds() {
        #expect(SheetDrag.height(isExpanded: true, translation: 100, collapsed: 300, expanded: 800) == 700)
        #expect(SheetDrag.height(isExpanded: false, translation: -100, collapsed: 300, expanded: 800) == 400)
        #expect(SheetDrag.height(isExpanded: true, translation: -100, collapsed: 300, expanded: 800) == 800)
        #expect(SheetDrag.height(isExpanded: false, translation: 900, collapsed: 300, expanded: 800) == 300)
    }

    @Test func snapsOnlyPastTheThreshold() {
        #expect(SheetDrag.settled(isExpanded: true, translation: 61) == false)
        #expect(SheetDrag.settled(isExpanded: false, translation: -61) == true)
        #expect(SheetDrag.settled(isExpanded: true, translation: 40) == true)
        #expect(SheetDrag.settled(isExpanded: false, translation: -40) == false)
    }

    @Test func headerAlwaysDrags() {
        #expect(SheetDrag.canStart(translation: -10, fromList: false, isExpanded: false, listOffset: 200))
    }

    /// The list only gives a drag to the sheet when pulling down from its top while expanded.
    @Test func listHandsOverOnlyAPullFromTheTop() {
        #expect(SheetDrag.canStart(translation: 10, fromList: true, isExpanded: true, listOffset: 0))
        #expect(!SheetDrag.canStart(translation: -10, fromList: true, isExpanded: true, listOffset: 0))
        #expect(!SheetDrag.canStart(translation: 10, fromList: true, isExpanded: true, listOffset: 40))
        #expect(!SheetDrag.canStart(translation: 10, fromList: true, isExpanded: false, listOffset: 0))
    }
}

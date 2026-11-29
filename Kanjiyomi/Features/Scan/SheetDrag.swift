//
//  SheetDrag.swift
//  Kanjiyomi
//

import CoreGraphics

/// Rules for dragging the scan result sheet, kept apart from the view so they can be tested.
enum SheetDrag {
    /// How far a drag has to travel before the sheet changes state instead of springing back.
    static let snapThreshold: CGFloat = 60

    /// The header always moves the sheet. The list only hands a drag over when it is expanded,
    /// already scrolled to the top and being pulled down; anything else is a normal scroll.
    static func canStart(
        translation: CGFloat,
        fromList: Bool,
        isExpanded: Bool,
        listOffset: CGFloat
    ) -> Bool {
        guard fromList else { return true }
        return isExpanded && listOffset <= 0.5 && translation > 0
    }

    /// Where the sheet ends up once the finger lifts.
    static func settled(isExpanded: Bool, translation: CGFloat) -> Bool {
        if translation < -snapThreshold { return true }
        if translation > snapThreshold { return false }
        return isExpanded
    }

    /// The sheet's height while a drag is in flight. `translation` is nil when no drag is,
    /// which is also what a cancelled drag falls back to.
    static func height(
        isExpanded: Bool,
        translation: CGFloat?,
        collapsed: CGFloat,
        expanded: CGFloat
    ) -> CGFloat {
        let base = isExpanded ? expanded : collapsed
        return min(max(base - (translation ?? 0), collapsed), expanded)
    }
}

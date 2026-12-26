//
//  DSMaskedEdit.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 25/12/26.
//

import Foundation

/// The masked text of a digit field after a user edit, and where the cursor belongs.
struct DSMaskedEdit {

    let text: String
    let cursor: Int

    /// Masks edited text, keeping the cursor after the same digit.
    ///
    /// Deleting only a separator removes the digit before it.
    ///
    /// - Parameters:
    ///   - oldValue: The text before the edit.
    ///   - newValue: The text after the edit, not yet masked.
    ///   - cursor: The cursor position in `newValue`.
    ///   - digits: Reads the accepted digits of a text.
    ///   - mask: Adds the separators to the digits.
    init(
        from oldValue: String,
        to newValue: String,
        cursor: Int,
        digits: (String) -> String,
        mask: (String) -> String
    ) {
        var accepted = digits(newValue)
        var digitsBefore = digits(String(newValue.prefix(cursor))).count
        let removedSeparator = newValue.count < oldValue.count && accepted == digits(oldValue)
        if removedSeparator, digitsBefore > 0 {
            digitsBefore -= 1
            let index = accepted.index(accepted.startIndex, offsetBy: digitsBefore)
            accepted.remove(at: index)
        }
        let masked = mask(accepted)
        self.text = masked
        self.cursor = Self.position(afterDigit: digitsBefore, in: masked)
    }

    private static func position(
        afterDigit count: Int,
        in text: String
    ) -> Int {
        guard count > 0 else {
            return text.prefix { !$0.isNumber }.count
        }
        var seen = 0
        for (offset, character) in text.enumerated() where character.isNumber {
            seen += 1
            if seen == count {
                return offset + 1
            }
        }
        return text.count
    }
}

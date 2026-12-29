//
//  DSPhoneFormat.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 25/12/26.
//

import Foundation

/// Masks the `(##) ##-##-##-##` text of a ten digit phone number.
enum DSPhoneFormat {

    private static let digitCount = 10

    private static let countryCode = "+52"

    private static let separators = [
        0: "(",
        2: ") ",
        4: "-",
        6: "-",
        8: "-"
    ]

    static func masked(_ input: String) -> String {
        var result = ""
        let accepted = digits(in: input)
        for (offset, digit) in accepted.enumerated() {
            result.append(separators[offset] ?? "")
            result.append(digit)
        }
        return result
    }

    static func edit(
        from oldValue: String,
        to newValue: String,
        cursor: Int
    ) -> DSMaskedEdit {
        DSMaskedEdit(
            from: oldValue,
            to: newValue,
            cursor: cursor,
            digits: digits(in:),
            mask: masked
        )
    }

    static func digits(in input: String) -> String {
        let national = input.hasPrefix(countryCode) ? input.dropFirst(countryCode.count) : input[...]
        let numbers = national.filter { $0.isASCII && $0.isNumber }
        return String(numbers.prefix(digitCount))
    }
}

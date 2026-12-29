//
//  DSDateOfBirthFormat.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 25/12/26.
//

import Foundation

/// Masks, parses and formats the `dd/MM/yyyy` text of a date of birth.
///
/// Dates use the Gregorian calendar in the device time zone, at noon, so a time zone conversion keeps the day.
enum DSDateOfBirthFormat {

    private static let digitCount = 8

    private static let separatorOffsets = [2, 4]

    private static let earliestYear = 1900

    private static var calendar: Calendar {
        Calendar(identifier: .gregorian)
    }

    static func masked(_ input: String) -> String {
        var result = ""
        let accepted = digits(in: input)
            .prefix(digitCount)
        for (offset, digit) in accepted.enumerated() {
            if separatorOffsets.contains(offset) {
                result.append("/")
            }
            result.append(String(digit))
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
            digits: digitText(in:),
            mask: masked
        )
    }

    private static func digitText(in input: String) -> String {
        let values = digits(in: input)
        return values.reduce(into: "") { $0.append(String($1)) }
    }

    static func isComplete(_ text: String) -> Bool {
        digits(in: text).count >= digitCount
    }

    static func date(
        from text: String,
        today: Date = .now
    ) -> Date? {
        let values = digits(in: text)
        guard values.count == digitCount else {
            return nil
        }
        let day = number(values[0..<2])
        let month = number(values[2..<4])
        let year = number(values[4..<8])
        let components = DateComponents(
            year: year,
            month: month,
            day: day,
            hour: 12
        )
        guard year >= earliestYear, let date = calendar.date(from: components) else {
            return nil
        }
        let resolved = calendar.dateComponents([.year, .month, .day], from: date)
        guard resolved.year == year, resolved.month == month, resolved.day == day else {
            return nil
        }
        return calendar.startOfDay(for: date) <= calendar.startOfDay(for: today) ? date : nil
    }

    static func text(from date: Date) -> String {
        let components = calendar.dateComponents([.year, .month, .day], from: date)
        return String(
            format: "%02d/%02d/%04d",
            components.day ?? 0,
            components.month ?? 0,
            components.year ?? 0
        )
    }

    static func isSameDay(
        _ first: Date?,
        _ second: Date?
    ) -> Bool {
        guard let first, let second else {
            return first == nil && second == nil
        }
        return calendar.isDate(first, inSameDayAs: second)
    }

    private static func digits(in input: String) -> [Int] {
        input
            .compactMap(\.wholeNumberValue)
            .filter { $0 >= 0 && $0 <= 9 }
    }

    private static func number(_ digits: ArraySlice<Int>) -> Int {
        digits.reduce(0) { $0 * 10 + $1 }
    }
}

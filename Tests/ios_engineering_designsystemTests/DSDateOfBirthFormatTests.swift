//
//  DSDateOfBirthFormatTests.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 25/12/26.
//

import Foundation
import Testing
@testable import ios_engineering_designsystem

@Suite("Date of birth format")
struct DSDateOfBirthFormatTests {

    @Test(
        "Given typed digits, when masking, then slashes appear only before a following digit",
        arguments: [
            ("", ""),
            ("04", "04"),
            ("040", "04/0"),
            ("0406", "04/06"),
            ("04061", "04/06/1"),
            ("04/06/", "04/06"),
            ("04/", "04"),
            ("04061990", "04/06/1990"),
            ("040619901234", "04/06/1990"),
            ("a0 4-0.6x", "04/06")
        ]
    )
    func masking(
        input: String,
        expected: String
    ) {
        let result = DSDateOfBirthFormat.masked(input)

        #expect(result == expected)
    }

    @Test(
        "Given an edit in the middle, when masking it, then the cursor stays after the same digit",
        arguments: [
            ("04/06/1994", "04/0/1994", 4, "04/01/994", 4),
            ("04/01/994", "04/071/994", 5, "04/07/1994", 5),
            ("04/06/1994", "04/061994", 5, "04/01/994", 4),
            ("04/06", "04/0", 4, "04/0", 4),
            ("", "0", 1, "0", 1)
        ]
    )
    func editing(
        oldValue: String,
        newValue: String,
        cursor: Int,
        expected: String,
        expectedCursor: Int
    ) {
        let result = DSDateOfBirthFormat.edit(
            from: oldValue,
            to: newValue,
            cursor: cursor
        )

        #expect(result.text == expected)
        #expect(result.cursor == expectedCursor)
    }

    @Test("Given a complete past date, when parsing, then it returns that day at noon")
    func parseValidDate() throws {
        let today = try day(2026, 12, 25)

        let result = DSDateOfBirthFormat.date(
            from: "04/06/1990",
            today: today
        )

        #expect(result == (try day(1990, 6, 4)))
    }

    @Test(
        "Given text that is not a birth date, when parsing, then it returns nil",
        arguments: [
            "",
            "04/06/199",
            "31/02/1990",
            "29/02/1991",
            "00/06/1990",
            "04/13/1990",
            "31/12/1899",
            "26/12/2026"
        ]
    )
    func parseInvalidDate(text: String) throws {
        let today = try day(2026, 12, 25)

        let result = DSDateOfBirthFormat.date(
            from: text,
            today: today
        )

        #expect(result == nil)
    }

    @Test(
        "Given a limit date, when parsing, then it is accepted",
        arguments: [
            "25/12/2026",
            "01/01/1900",
            "29/02/1992"
        ]
    )
    func parseLimitDate(text: String) throws {
        let today = try day(2026, 12, 25)

        let result = DSDateOfBirthFormat.date(
            from: text,
            today: today
        )

        #expect(result != nil)
    }

    @Test("Given a date, when formatting it, then parsing returns the same day")
    func roundTrip() throws {
        let date = try day(2001, 3, 9)

        let text = DSDateOfBirthFormat.text(from: date)

        #expect(text == "09/03/2001")
        #expect(DSDateOfBirthFormat.date(from: text) == date)
    }

    @Test("Given two times of one day, when comparing, then they are the same day")
    func sameDay() throws {
        let noon = try day(1990, 6, 4)

        let later = noon.addingTimeInterval(3600)

        #expect(DSDateOfBirthFormat.isSameDay(noon, later))
        #expect(DSDateOfBirthFormat.isSameDay(nil, nil))
        #expect(!DSDateOfBirthFormat.isSameDay(noon, nil))
    }

    private func day(
        _ year: Int,
        _ month: Int,
        _ day: Int
    ) throws -> Date {
        let components = DateComponents(
            year: year,
            month: month,
            day: day,
            hour: 12
        )
        return try #require(Calendar(identifier: .gregorian).date(from: components))
    }
}

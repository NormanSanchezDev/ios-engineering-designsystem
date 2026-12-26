//
//  DSPhoneFormatTests.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 25/12/26.
//

import Testing
@testable import ios_engineering_designsystem

@Suite("Phone format")
struct DSPhoneFormatTests {

    @Test(
        "Given typed digits, when masking, then separators appear only before a following digit",
        arguments: [
            ("", ""),
            ("5", "(5"),
            ("56", "(56"),
            ("562", "(56) 2"),
            ("5625", "(56) 25"),
            ("56250", "(56) 25-0"),
            ("562506", "(56) 25-06"),
            ("56250683", "(56) 25-06-83"),
            ("5625068370", "(56) 25-06-83-70"),
            ("562506837099", "(56) 25-06-83-70")
        ]
    )
    func masking(
        input: String,
        expected: String
    ) {
        let result = DSPhoneFormat.masked(input)

        #expect(result == expected)
    }

    @Test(
        "Given a masked number with its last character deleted, when masking, then no separator is left",
        arguments: [
            ("(56) 25-06-83-7", "(56) 25-06-83-7"),
            ("(56) 25-06-83-", "(56) 25-06-83"),
            ("(56) 2", "(56) 2"),
            ("(56) ", "(56"),
            ("(", "")
        ]
    )
    func deleting(
        input: String,
        expected: String
    ) {
        let result = DSPhoneFormat.masked(input)

        #expect(result == expected)
    }

    @Test(
        "Given an edit in the middle, when masking it, then the cursor stays after the same digit",
        arguments: [
            ("(56) 25-06-83-70", "(56) 25-0-83-70", 9, "(56) 25-08-37-0", 9),
            ("(56) 25-08-37-0", "(56) 25-098-37-0", 10, "(56) 25-09-83-70", 10),
            ("(56) 25-06-83-70", "(56) 25-06-183-70", 12, "(56) 25-06-18-37", 12),
            ("(56) 25-06", "(56) 2506", 7, "(56) 20-6", 6),
            ("(56) 25", "56) 25", 0, "(56) 25", 1),
            ("(56) 25-06-83-7", "(56) 25-06-83-", 14, "(56) 25-06-83", 13),
            ("", "5", 1, "(5", 2),
            ("", "+52 5625068370", 14, "(56) 25-06-83-70", 16)
        ]
    )
    func editing(
        oldValue: String,
        newValue: String,
        cursor: Int,
        expected: String,
        expectedCursor: Int
    ) {
        let result = DSPhoneFormat.edit(
            from: oldValue,
            to: newValue,
            cursor: cursor
        )

        #expect(result.text == expected)
        #expect(result.cursor == expectedCursor)
    }

    @Test(
        "Given text with symbols, when reading digits, then only the national number remains",
        arguments: [
            ("(56) 25-06-83-70", "5625068370"),
            ("+52 56 2506 8370", "5625068370"),
            ("5256250683", "5256250683"),
            ("a5-b6", "56")
        ]
    )
    func digits(
        input: String,
        expected: String
    ) {
        let result = DSPhoneFormat.digits(in: input)

        #expect(result == expected)
    }
}

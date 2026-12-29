//
//  DSHTMLParserTests.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI
import Testing
@testable import ios_engineering_designsystem

@Suite("HTML parser")
struct DSHTMLParserTests {

    private let parser = DSHTMLParser(linkColor: .red)

    @Test("Given bold and plain text, when parsing, then only the bold run is strongly emphasized")
    func bold() {
        let result = parser.parse("<b>Hola</b> mundo")

        #expect(String(result.characters) == "Hola mundo")
        let intents = result.runs.map { $0.inlinePresentationIntent }
        #expect(intents == [.stronglyEmphasized, nil])
    }

    @Test("Given emphasis tags, when parsing, then strong and em map to bold and italic")
    func emphasis() {
        let result = parser.parse("<strong>a</strong><em>b</em>")

        let intents = result.runs.map { $0.inlinePresentationIntent }
        #expect(intents == [.stronglyEmphasized, .emphasized])
    }

    @Test("Given a link, when parsing, then it has the url and the link color")
    func link() {
        let result = parser.parse("<a href=\"https://example.com/a?b=1\">sitio</a> fin")

        let run = result.runs.first
        #expect(run?.link == URL(string: "https://example.com/a?b=1"))
        #expect(run?.foregroundColor == .red)
        #expect(String(result.characters) == "sitio fin")
        #expect(result.runs.last?.link == nil)
    }

    @Test("Given a link with single quotes, when parsing, then the url is read")
    func singleQuotes() {
        let result = parser.parse("<a href='https://example.com'>sitio</a>")

        #expect(result.runs.first?.link == URL(string: "https://example.com"))
    }

    @Test("Given any markup, when parsing, then nothing is underlined")
    func noUnderline() {
        let result = parser.parse("<u>sub</u> <a href=\"https://example.com\">link</a>")

        #expect(result.runs.allSatisfy { $0.underlineStyle == nil })
        #expect(String(result.characters) == "sub link")
    }

    @Test("Given an unsafe scheme, when parsing, then the text stays and the link is dropped")
    func unsafeScheme() {
        let result = parser.parse("<a href=\"javascript:alert(1)\">x</a>")

        #expect(String(result.characters) == "x")
        #expect(result.runs.allSatisfy { $0.link == nil })
    }

    @Test("Given line breaks and entities, when parsing, then they are decoded")
    func breaksAndEntities() {
        let result = parser.parse("a<br>b<br/>c &amp; d &lt;e&gt;")

        #expect(String(result.characters) == "a\nb\nc & d <e>")
    }

    @Test("Given an unknown tag, when parsing, then its content is kept")
    func unknownTag() {
        let result = parser.parse("<span class=\"x\">texto</span>")

        #expect(String(result.characters) == "texto")
    }

    @Test("Given a lone angle bracket, when parsing, then it stays as text")
    func loneBracket() {
        let result = parser.parse("2 < 3")

        #expect(String(result.characters) == "2 < 3")
    }

    @Test("Given a lone angle bracket before a tag, when parsing, then the tag still applies")
    func loneBracketBeforeTag() {
        let result = parser.parse("2 < 3 <b>ok</b>")

        #expect(String(result.characters) == "2 < 3 ok")
        #expect(result.runs.last?.inlinePresentationIntent == .stronglyEmphasized)
    }

    @Test("Given text with no markup, when checking, then it is plain")
    func plain() {
        #expect(!DSHTMLParser.containsMarkup("Hola"))
        #expect(DSHTMLParser.containsMarkup("<b>Hola</b>"))
    }
}

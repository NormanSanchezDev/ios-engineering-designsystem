//
//  DSHTMLParser.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

/// Converts a small subset of HTML into an `AttributedString`.
///
/// Supported tags are `b`, `strong`, `i`, `em`, `a` and `br`. Any other tag is dropped and its
/// content is kept. Nothing is underlined, links included. Only `http`, `https`, `mailto` and
/// `tel` links are kept.
struct DSHTMLParser {

    private static let allowedSchemes: Set<String> = [
        "http",
        "https",
        "mailto",
        "tel"
    ]

    private static let entities: [(String, String)] = [
        ("&nbsp;", "\u{00A0}"),
        ("&lt;", "<"),
        ("&gt;", ">"),
        ("&quot;", "\""),
        ("&apos;", "'"),
        ("&#39;", "'"),
        ("&amp;", "&")
    ]

    let linkColor: Color

    static func containsMarkup(_ string: String) -> Bool {
        string.contains("<") || string.contains("&")
    }

    func parse(_ html: String) -> AttributedString {
        var builder = Builder(linkColor: linkColor)
        var remaining = html[...]

        while let open = remaining.firstIndex(of: "<") {
            let afterOpen = remaining.index(after: open)
            guard Self.startsTag(remaining[afterOpen...]) else {
                builder.append(Self.decoded(remaining[..<afterOpen]))
                remaining = remaining[afterOpen...]
                continue
            }
            guard let close = remaining[open...].firstIndex(of: ">") else {
                break
            }
            builder.append(Self.decoded(remaining[..<open]))
            builder.apply(String(remaining[remaining.index(after: open)..<close]))
            remaining = remaining[remaining.index(after: close)...]
        }
        builder.append(Self.decoded(remaining))
        return builder.result
    }

    private static func startsTag(_ text: Substring) -> Bool {
        let name = text.first == "/" ? text.dropFirst() : text
        return name.first?.isLetter == true || text.first == "!"
    }

    private static func decoded(_ text: Substring) -> String {
        entities.reduce(String(text)) { partial, entity in
            partial.replacingOccurrences(of: entity.0, with: entity.1)
        }
    }

    private struct Builder {

        let linkColor: Color
        var result = AttributedString()
        private var boldDepth = 0
        private var italicDepth = 0
        private var link: URL?

        init(linkColor: Color) {
            self.linkColor = linkColor
        }

        mutating func apply(_ tag: String) {
            let isClosing = tag.hasPrefix("/")
            let body = isClosing ? String(tag.dropFirst()) : tag
            let name = body
                .prefix { !$0.isWhitespace && $0 != "/" }
                .lowercased()
            let step = isClosing ? -1 : 1

            switch name {
            case "b", "strong":
                boldDepth = max(0, boldDepth + step)
            case "i", "em":
                italicDepth = max(0, italicDepth + step)
            case "a":
                link = isClosing ? nil : Self.url(from: body)
            case "br":
                append("\n")
            default:
                break
            }
        }

        mutating func append(_ text: String) {
            guard !text.isEmpty else {
                return
            }
            var run = AttributedString(text)
            var intent: InlinePresentationIntent = []
            if boldDepth > 0 {
                intent.insert(.stronglyEmphasized)
            }
            if italicDepth > 0 {
                intent.insert(.emphasized)
            }
            if !intent.isEmpty {
                run.inlinePresentationIntent = intent
            }
            if let link {
                run.link = link
                run.foregroundColor = linkColor
            }
            result.append(run)
        }

        private static func url(from tag: String) -> URL? {
            guard let value = attribute("href", in: tag) else {
                return nil
            }
            guard let url = URL(string: value) else {
                return nil
            }
            guard let scheme = url.scheme?.lowercased() else {
                return nil
            }
            return DSHTMLParser.allowedSchemes.contains(scheme) ? url : nil
        }

        private static func attribute(_ name: String, in tag: String) -> String? {
            guard let range = tag.range(of: "\(name)=", options: .caseInsensitive) else {
                return nil
            }
            let value = tag[range.upperBound...]
            guard let first = value.first else {
                return nil
            }
            guard first == "\"" || first == "'" else {
                return DSHTMLParser.decoded(value.prefix { !$0.isWhitespace })
            }
            let content = value.dropFirst()
            guard let end = content.firstIndex(of: first) else {
                return nil
            }
            return DSHTMLParser.decoded(content[..<end])
        }
    }
}

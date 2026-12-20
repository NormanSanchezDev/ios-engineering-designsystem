//
//  LoremGenerator.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import LoremIpsum

/// Generates placeholder text using LoremIpsum.
public struct LoremGenerator {
    /// Creates a new Lorem text generator.
    public init() {}

    /// Generates a string containing the specified number of words.
    /// - Parameter numberOfWords: The number of words to generate.
    /// - Returns: The generated placeholder text.
    public func generate(numberOfWords: Int) -> String {
        String.Lorem(generate: .word(num: numberOfWords))
    }
}

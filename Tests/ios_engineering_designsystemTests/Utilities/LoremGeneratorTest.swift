//
//  LoremGeneratorTest.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import Testing
import ios_engineering_designsystem

@Test("Given a Lorem generator, when generating one word, then it returns one word")
func generateOneWord() {
    // Given
    let generator = LoremGenerator()

    // When
    let result = generator.generate(numberOfWords: 1)

    // Then
    #expect(result.split(whereSeparator: \.isWhitespace).count == 1)
}

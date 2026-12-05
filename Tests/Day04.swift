//
//  Day04.swift
//  AdventOfCode
//
//  Created by Noah Rubin on 12/4/26.
//

import Testing

@testable import AdventOfCode

// Make a copy of this file for every day to ensure the provided smoke tests
// pass.
struct Day04Tests {

  @Test func testPart1() async throws {
    let challenge = Day04(
      data: """
        rgbrgbrgbr
        ?rv
        o??v???y
        ??bg?v??
        ??b?????
        ???
        """
    )
    try await #expect(String(describing: challenge.part1()) == "16")
  }

  @Test func testPart2() async throws {
    let challenge = Day04(
      data: """
        rro??
        ?g
        ?g???
        ??r?????
        ??g?
        ??
        yy?v?o
        ???v
        b?g??
        ?y??v?or
        ????r?o
        ??
        ?????
        ?r??v?r
        """
    )
    try await #expect(String(describing: challenge.part2()) == "16")
  }
}

//
//  Day02.swift
//  AdventOfCode
//
//  Created by Noah Rubin on 12/4/26.
//

import Testing

@testable import AdventOfCode

// Make a copy of this file for every day to ensure the provided smoke tests
// pass.
struct Day02Tests {

  @Test func testPart1() async throws {
    let challenge = Day02(data: "obbvb\n")
    try await #expect(String(describing: challenge.part1()) == "16")
  }

  @Test func testPart2() async throws {
    let challenge = Day02(data: "rybryb\n")
    try await #expect(String(describing: challenge.part2()) == "32")
  }
}

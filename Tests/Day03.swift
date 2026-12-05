//
//  Day03.swift
//  AdventOfCode
//
//  Created by Noah Rubin on 12/4/26.
//

import Testing

@testable import AdventOfCode

// Make a copy of this file for every day to ensure the provided smoke tests
// pass.
struct Day03Tests {
  // Smoke test data provided in the challenge question
  let testData = """
    #...#..
    .......
    ..#...#
    .......
    #...#..
    .......
    ..#...#
    """

  @Test func testPart1() async throws {
    let challenge = Day03(data: testData)
    try await #expect(String(describing: challenge.part1()) == "2")
  }

  @Test func testPart2() async throws {
    let challenge = Day03(data: testData)
    try await #expect(String(describing: challenge.part2()) == "4")
  }
}

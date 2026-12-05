//
//  Day04.swift
//  AdventOfCode
//
//  Created by Noah Rubin on 12/4/26.
//

struct Day04: AdventDay {

  let input: [[Character?]]

  init(
    data: String
  ) {
    input =
      data
      .split(separator: "\n")
      .map {
        $0
          .split(separator: "")
          .map { $0.first?.nilIfQuestionMark }
      }
  }

  func part1() async throws -> Int {
    return
      input
      .map { Day04.makeBarcode(illegibleBarcode: $0) }
      .reduce(0, +)
  }

  func part2() async throws -> Int {
    return Self.makeBarcode(
      illegibleBarcode:
        input
        .joined()
        .map { $0 }
    )
  }

  private static func makeBarcode(illegibleBarcode: [Character?]) -> Int {
    let n = illegibleBarcode.count
    guard n > 0 else { return 0 }

    for p in 1...n {
      var pattern = [Character?](repeating: nil, count: p)
      var consistent = true

      for (i, char) in illegibleBarcode.enumerated() {
        guard let char else { continue }
        let slot = i % p
        if let existing = pattern[slot], existing != char {
          consistent = false
          break
        }
        pattern[slot] = char
      }

      if consistent { return p }
    }

    return n
  }
}

extension Character {
  var nilIfQuestionMark: Self? {
    self == "?" ? nil : self
  }
}

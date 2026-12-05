//
//  Day03.swift
//  AdventOfCode
//
//  Created by Noah Rubin on 12/3/26.
//

struct Day03: AdventDay {

  var data: String

  var input: [[Bool]] {
    data
      .split(separator: "\n")
      .map {
        $0
          .split(separator: "")
          .map { $0.first == "#" }
      }
  }

  func part1() async throws -> Int {
    let input = input
    var count: Int = 0
    for (rowIndex, row) in input.enumerated() {
      for (colIndex, value) in row.enumerated() {
        guard value else { continue }
        let remaining = row.count - colIndex
        for i in 1...remaining {
          guard let one = row[safe: colIndex + i],
            let two = input[safe: rowIndex + i]?[safe: colIndex],
            let three = input[safe: rowIndex + i]?[safe: colIndex + i],
            one,
            two,
            three
          else { continue }
          count += 1
        }
      }
    }
    return count
  }

  func part2() async throws -> Int {
    let grid = input
    let rows = grid.count
    let cols = grid[0].count

    var count = 0
    for r in 0..<rows {
      let row = grid[r]
      for c in 0..<cols where row[c] {
        let maxA = cols - 1 - c
        guard maxA >= 1 else { continue }

        for a in 1...maxA {
          // b is limited by: b <= c and a + b <= rows - 1 - r
          let maxB = min(c, rows - 1 - r - a)
          guard maxB >= 0 else { break }  // larger a only makes this worse

          let rowA = grid[r + a]
          for b in 0...maxB {
            // P1 = (r + a, c - b)
            guard rowA[c - b] else { continue }
            // P3 = (r + b, c + a)
            guard grid[r + b][c + a] else { continue }
            // P2 = (r + a + b, c + a - b)
            guard grid[r + a + b][c + a - b] else { continue }
            count += 1
          }
        }
      }
    }
    return count
  }
}

extension Collection {
  // Returns the element at the specified index if it is within bounds, otherwise nil.
  subscript(safe index: Index) -> Element? {
    indices.contains(index) ? self[index] : nil
  }
}

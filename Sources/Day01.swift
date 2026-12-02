//
//  Day01.swift
//  AdventOfCode
//
//  Created by Noah Rubin on 12/1/26.
//

struct Day01: AdventDay {
  
  static let releventElements: Int = 3
  
  static let areInIncreasingOrder: @Sendable ((key: Int, value: Int), (key: Int, value: Int)) -> Bool = { first, second in
    return first.value < second.value
  }
  
  var data: String

  var entities: [Int] {
    data
      .split(separator: "\n")
      .compactMap { Int($0) }
  }
  
  var counts: [Int: Int] {
    entities.reduce(into: [:]) { counts, entity in
      counts[entity, default: 0] += 1
    }
  }
  
  func part1() async throws -> Int {
    counts
      .max(count: Self.releventElements, sortedBy: Self.areInIncreasingOrder)
      .keyProduct()
  }
  
  func part2() async throws -> Int {
    counts
      .min(count: Self.releventElements, sortedBy: Self.areInIncreasingOrder)
      .keyProduct()
  }
}

extension Sequence {
  @inlinable
  func keyProduct<Value>() -> Int where Element == (key: Int, value: Value) {
    reduce(1) { $0 * $1.key }
  }
}

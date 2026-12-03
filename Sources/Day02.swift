//
//  Day02.swift
//  AdventOfCode
//
//  Created by Noah Rubin on 12/1/26.
//

struct Day02: AdventDay {
  
  var data: String
  
  var program: LinkedList<Character> {
    var data = data.split(separator: "")
    data.removeLast()
    var list: LinkedList<Character> = LinkedList()
    data.forEach { Substring in
      guard let first = Substring.first else { return }
      list.append(first)
    }
    return list
  }
  
  var counts: [Character: Int] {
    var data = data.split(separator: "")
    data.removeLast()
    return data.reduce(into: [:]) { counts, entity in
      counts[entity.first!, default: 0] += 1
    }
  }
  
  var sortedProgram: LinkedList<Character> {
    let order: [Character] = ["r", "v", "b", "g", "y", "o"]
    var list: LinkedList<Character> = LinkedList()
    order.forEach { Character in
      var count = counts[Character] ?? 0
      while (count > 0) {
        list.append(Character)
        count -= 1
      }
    }
    return list
  }
  
  func part1() async throws -> Int {
    var currentColor: Colors = Colors.r.next
    var count: Int = 0
    var curr = program.head
    while (curr != nil) {
      while (curr?.value != currentColor.rawValue) {
        currentColor = currentColor.next
        count+=1
      }
      count+=1
      curr = curr?.next
      currentColor = currentColor.next
    }
    
    return count
  }
  
  func part2() async throws -> Int {
    // get count array of instructions
    // sort in order rvbgyo
    var currentColor: Colors = Colors.r.next
    var count: Int = 0
    var curr = sortedProgram.head
    while (curr != nil) {
      while (curr?.value != currentColor.rawValue) {
        currentColor = currentColor.next
        count+=1
      }
      count+=1
      curr = curr?.next
      currentColor = currentColor.next
    }
    
    return count
  }
  
}

enum Colors: Character {
  case r = "r"
  case o = "o"
  case y = "y"
  case g = "g"
  case b = "b"
  case v = "v"
  
  var next: Self {
    switch self {
    case .r:
        .o
    case .o:
        .y
    case .y:
        .g
    case .g:
        .b
    case .b:
        .v
    case .v:
        .r
    }
  }
}

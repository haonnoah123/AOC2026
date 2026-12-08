//
//  Day05.swift
//  AdventOfCode
//
//  Created by Noah Rubin on 12/6/26.
//

struct Day05: AdventDay {
  
  let buttons: [Button]
  
  init(
    data: String
  ) {
    buttons = data
      .split(separator: " ")
      .map { String($0) }
      .map { Button(button: $0) }
  }

  func processButton(button: Button?, curr: String, maxLength: Int?) -> String {
    guard let button else { return curr }
    var updated = curr
    switch button {
    case .append(let value):
      updated.append(String(value))
    case .multiply(let value):
      updated = String(Int(updated)! * value)
    case .divide(let value):
      updated = String(Int(updated)! / value)
    case .swap(let from, let to):
      updated.replace(String(from), with: String(to))
    case .octal:
      updated = String(Int(updated)!, radix: 8)
    case .backspace:
      if updated.count > 1 {
        updated.removeLast()
      } else {
        updated = "0"
      }
    }
    updated
      .trimPrefix("0")
    if let maxLength,
       updated.count > maxLength {
      updated = curr
    }
    return updated == "" ? "0" : updated
  }
  
  func reachableValues(maxPresses: Int, maxLength: Int? = nil) -> Set<Int> {
    var visited: Set<String> = ["0"]
    var frontier: [String] = ["0"]
    
    for _ in 0..<maxPresses {
      var next: [String] = []
      for state in frontier {
        for button in buttons {
          let result = processButton(
            button: button, curr: state, maxLength: maxLength
          )
          if visited.insert(result).inserted {
            next.append(result)
          }
        }
      }
      if next.isEmpty { break }
      frontier = next
    }
    
    return Set(visited.compactMap { Int($0) })
  }
  
  func part1() async throws -> Int {
    return reachableValues(maxPresses: 3)
      .reduce(0, +)
  }
  
  func part2() async throws -> Int {
    return reachableValues(maxPresses: 100, maxLength: 4)
      .reduce(0, +)
  }
  
}

enum Button: Equatable, Hashable {
  case append(value: Int)
  case multiply(value: Int)
  case divide(value: Int)
  case swap(from: Int, to: Int)
  case octal
  case backspace
  
  init(
    button: String
  ) {
    var parsedButton = button
    parsedButton.removeFirst()
    parsedButton.removeLast()
    if parsedButton.count == 1 {
      self = .append(value: Int(parsedButton)! )
      return
    }
    
    let firstChar: Character = parsedButton.first!
    if firstChar == "*" {
      parsedButton.removeFirst()
      self = .multiply(value: Int(parsedButton)! )
    } else if firstChar == "/" {
      parsedButton.removeFirst()
      self = .divide(value: Int(parsedButton)! )
    } else if firstChar == "o" {
      self = .octal
    } else if firstChar == "b" {
      self = .backspace
    } else {
      let parts = parsedButton.split(separator: "->")
      self = .swap(
        from: Int(parts[0])!,
        to: Int(parts[1].trimmingCharacters(in: ["]"]))!
      )
    }
  }
}

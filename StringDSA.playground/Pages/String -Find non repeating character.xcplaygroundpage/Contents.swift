//: [Previous](@previous)

import Foundation

var greeting = "Hello, playground"

//: [Next](@next)

func firstUniqChar(_ s: String) -> Int {
    //concept - hash map
    var freq = [Character: Int]()
    
    for char in s {
        freq[char, default: 0] += 1
    }
    
    for (index, char) in s.enumerated() {
        
        if freq[char] == 1 {
            return index
        }
    }
    
    return -1
}

firstUniqChar("etelecom")

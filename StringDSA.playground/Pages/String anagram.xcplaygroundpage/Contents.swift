//: [Previous](@previous)

import Foundation

var greeting = "Hello, playground"
let string1 = "swift"
let string2 = "iftwsa"

//: [Next](@next)

func isAnagram(_ str1: String, _ str2: String) -> Bool {
    return str1.sorted() == str2.sorted()
}

func isAnagram1() -> Bool {
    //concept - hash map
    var frequency = [Character: Int]()
    
    for char in string1 {
        frequency[char, default: 0] += 1 // if particular charater is there in dictionary already then start with previous count and +1 to it, if its new character then start with 0 and it will automatically add +1
    }
    
    for char in string2 {
        guard let count = frequency[char], count > 0 else { return false }
        
        frequency[char] = count - 1
    }
    
    return true
}


isAnagram(string1, string2)
isAnagram1()

func isAnagram2(_ s: String, _ t: String) -> Bool {
    // Anagrams must have the exact same length
    guard s.count == t.count else { return false }
    
    var charCounts = [Character: Int]()
    
    // Process both strings simultaneously in exactly one loop
    for (charS, charT) in zip(s, t) {
        charCounts[charS, default: 0] += 1
        charCounts[charT, default: 0] -= 1
    }
    
    // If all counts returned to 0, they are anagrams
    // values.contains(where:) is highly optimized and avoids extra loops
    return !charCounts.values.contains { $0 != 0 }
}

// Test Examples
print(isAnagram2("listen", "silent")) // Returns true
print(isAnagram2("rat", "car"))       // Returns false

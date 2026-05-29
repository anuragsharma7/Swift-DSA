//: [Previous](@previous)

import Foundation

var greeting = "Hello, playground"

//: [Next](@next)

func isPalindrome(_ i: String) -> Bool {
//    concept - two pointer - with Array
    
    guard !i.isEmpty else { return false }
    
    var arrOfString = Array(i.lowercased())
    
    var first = 0
    var last = arrOfString.count - 1
    
    while (first < last) {
        
        while (last < first && !isAlphanumeric(arrOfString[first])) {
            first += 1
        }
        
        while (last < first && !isAlphanumeric(arrOfString[first])) {
            last -= 1
        }
        
        if arrOfString[first] != arrOfString[last] {
            false
        }
        
    }
    
    first += 1
    last -= 1
    
    return true
    
}

func isAlphanumeric(_ char: Character) -> Bool {
    return char.isNumber || char.isLetter
}

isPalindrome("ajaao")


// without array
//abcdd


//func isPalindrome1(_ inputStr: String) -> Bool {
//    //    concept - two pointer
//    
//    guard !text.isEmpty else { return false }
//    
//    let first = inputStr.startIndex
//    let last = inputStr.endIndex
//    
//    while first < second {
//        if inputStr
//    }
//}
 

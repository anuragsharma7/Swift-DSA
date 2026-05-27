import UIKit

var greeting = "Hello, playground"

// second largest in array
// [23,45,2,5,8,22,1,98,32]
// output - 45

func secondLargest(_ inputArr: [Int]) -> Int? {
    
    var largest = Int.min
    
    var secondNo = Int.min
    
    for num in inputArr {
        if num > largest {
            
            secondNo = largest
            print(secondNo)
            print(largest)
            
            largest = num
            
        } else if num > secondNo && num < largest {
            print("num is", num)
            secondNo = num
            print(secondNo)
        }
        
    }
    
    return secondNo == Int.min ? nil: secondNo
}

let input = [23,45,2,5,8,22,1,98,32]


print(secondLargest(input))

GCD- Low level API

- sync - Blocks current thread
- async - Doesn’t block
- serial - Executes tasks one at a time
- concurrent - Executes multiple tasks in parallel

Dispatch barrrier,
Dispatch group

SOLID example

MVVM

ViewModel communication -

Delegates
Closures
Combine publishers
SwiftUI binding

Git questions

Agile Methodology
✅ Q. How have you implemented Agile?

Scrum/Kanban

Daily standups

Sprint planning

Story point estimation

Retrospectives

Grooming

As a Lead:

Work with Product/Design

Break down tasks

Manage dependencies

Support team blockers


Combine - Reactive framework to handle async events via streams.

Publisher
Subscriber
Operator
Cancellable


Debouncing example


Request Builder → Network Client → Repository → ViewModel
What is repository, with exampl e?

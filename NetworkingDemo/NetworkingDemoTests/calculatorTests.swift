//
//  calculatorTests.swift
//  NetworkingDemoTests
//
//  Created by Manazir Ali on 2026-11-25.
//

import Testing
import NetworkingDemo

struct calculatorTests {
    let calc: Calculator
        
    init() {
        calc = Calculator()
    }
    
    @Test
    func addTwoNumbers() {
        #expect(calc.add(2, 3) == 5)
        #expect(calc.add(-1, 3) == 2)
        #expect(calc.add(-1, -3) == -4)
        #expect(calc.add(0, 0) == 0)
    }
    
    @Test
    func isEven() {
        #expect(calc.isEven(4) == true)
        #expect(calc.isEven(5) == false)
        #expect(calc.isEven(0) == true)
        #expect(calc.isEven(-4) == true)
    }
    
    @Test
    func safeDivide() {
        #expect(calc.safeDivide(10, by: 2) == 5)
        #expect(calc.safeDivide(1, by: 0) == nil)
        #expect(calc.safeDivide(10, by: -2) == -5)
        #expect(calc.safeDivide(0, by: 5) == 0)
    }
    
    @Test
    func divide() {
        try?  #expect(calc.divide(10, by: 2) == 5)
        try? #expect( calc.divide(10, by: -2) == -5)
        try? #expect(calc.divide(0, by: 5) == 0)
    }
    
    @Test
    func factorial() {
        try? #expect( calc.factorial(3) == 6)
        try? #expect( calc.factorial(5) == 120)
        try? #expect( calc.factorial(10) == 3628800)
    }
    
}

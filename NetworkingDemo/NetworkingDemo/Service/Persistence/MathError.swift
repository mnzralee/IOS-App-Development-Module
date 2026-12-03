//
//  MathError.swift
//  NetworkingDemo
//
//  Created by Manazir Ali on 2026-11-25.
//

import Foundation
 
 
 
 
public enum MathError: Error, Equatable {
 
    case divideByZero
 
    case negativeInput
 
}
 
 
 
 
public final class Calculator {
 
    public init() {
 
        
 
    }
 
 
 
 
    public func add(_ a: Int, _ b: Int) -> Int {
 
        a + b
 
    }
 
 
 
 
    public func isEven(_ n: Int) -> Bool {
 
        n % 2 == 0
 
    }
 
 
 
 
    public func divide(_ a: Int, by b: Int) throws -> Int {
 
        guard b != 0 else {
 
            throw MathError.divideByZero
 
        }
 
        
 
        return a / b
 
    }
 
 
 
 
    public func safeDivide(_ a: Int, by b: Int) -> Int? {
 
        b == 0 ? nil : a / b
 
    }
 
 
 
 
    public func factorial(_ n: Int) throws -> Int {
 
        guard n >= 0 else {
 
            throw MathError.negativeInput
 
        }
 
        return n <= 1 ? 1 : n * (try factorial(n - 1))
 
    }
 
}

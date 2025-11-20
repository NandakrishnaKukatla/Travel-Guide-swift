//
//  Home-viewmodel.swift
//  Travel Guide
//
//  Created by Nxtwave on 19/11/25.
//

import Foundation


extension Date {
    var greeting: String {
        let hour = Calendar.current.component(.hour, from: self)
        switch hour {
        case 0..<12:
            return "Good Morning"
        case 12..<18:
            return "Good Afternoon"
        case 18..<24:
            return "Good Evening"
        default:
            return "Hello"
        }
    }
}

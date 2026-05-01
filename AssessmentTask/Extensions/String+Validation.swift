//
//  Strings.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 4/29/26.
//

import Foundation

extension String {
    // gives true if text matches a valid email address pattern
    var isValidEmail: Bool {
        let range = NSRange(location: 0, length: utf16.count)
        let regex = try? NSRegularExpression(pattern: AppConstants.Validation.emailRegex)
        return regex?.firstMatch(in: self, range: range) != nil
    }
    
    // gives true if password is within 8 to 15 slab
    var isValidPassword: Bool {
        return count >= AppConstants.Validation.passwordMinLength &&
               count <= AppConstants.Validation.passwordMaxLength
    }
    
}

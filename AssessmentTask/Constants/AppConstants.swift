//
//  AppConstants.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 4/29/26.
//

import Foundation


// MARK: AppConstants
struct AppConstants {
    // UI Elements attributes
    struct UIComponents {
        static let cornerRadius : CGFloat = 12
    }
    
    // Validation keys
    struct Validation {
        static let passwordMinLength = 8
        static let passwordMaxLength = 15
        static let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
    }
    
    // User Session Keys
    struct SessionKeys {
        static let email = "email"
        static let password = "passowrd"
        static let isLoggedIn = "is_logged_in"
    }
}


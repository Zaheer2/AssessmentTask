//
//  SessionManager.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 4/29/26.
//

import Foundation

protocol SessionManagerProtocol {
    func saveSession(email: String, pwd: String)
    func clearSession()
    func isLoggedIn() -> Bool
}

final class SessionManager: SessionManagerProtocol {
    //MARK: - saveSession
    func saveSession(email: String, pwd: String) {
        KeychainManager.sharedInstance.save(value: email, forKey: AppConstants.SessionKeys.email)
        KeychainManager.sharedInstance.save(value: pwd, forKey: AppConstants.SessionKeys.password)
        // KeychainManager only supports String values, so persist Bool as "true"/"false".
        KeychainManager.sharedInstance.save(value: "true", forKey: AppConstants.SessionKeys.isLoggedIn)
    }
    
    //MARK: - clearSession
    func clearSession() {
        KeychainManager.sharedInstance.delete(forKey: AppConstants.SessionKeys.email)
        KeychainManager.sharedInstance.delete(forKey: AppConstants.SessionKeys.password)
        KeychainManager.sharedInstance.delete(forKey: AppConstants.SessionKeys.isLoggedIn)
    }

    //MARK: - isLoggedIn
    func isLoggedIn() -> Bool {
        guard
            let value = KeychainManager.sharedInstance.get(forKey: AppConstants.SessionKeys.isLoggedIn),
            let email = KeychainManager.sharedInstance.get(forKey: AppConstants.SessionKeys.email),
            let password = KeychainManager.sharedInstance.get(forKey: AppConstants.SessionKeys.password)
        else {
            return false
        }
        
        return value.lowercased() == "true" && !email.isEmpty && !password.isEmpty
    }
}

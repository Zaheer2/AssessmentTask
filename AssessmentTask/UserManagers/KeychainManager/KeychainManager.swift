//
//  KeychainManager.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 4/29/26.
//

import Foundation

class KeychainManager {
    static let sharedInstance = KeychainManager()
    private let service = "com.task.app"
    
    //MARK: - Save()
    // Saves a string value securely to Keychain for a given key
    func save(value: String, forKey key: String) {
        guard let data = value.data(using: .utf8) else { return }
        
        let query: [String: Any] = [
            kSecClass as String       : kSecClassGenericPassword,
            kSecAttrService as String : service,
            kSecAttrAccount as String : key,
            kSecValueData as String   : data
        ]
        
        SecItemDelete(query as CFDictionary)
        SecItemAdd(query as CFDictionary, nil)
    }
    
    //MARK: - Get()
    // Retrieves a stored string value from Keychain for a given key
    func get(forKey key: String) -> String? {
        let query: [String: Any] = [
            kSecClass as String            : kSecClassGenericPassword,
            kSecAttrService as String      : service,
            kSecAttrAccount as String      : key,
            kSecReturnData as String       : true,
            kSecMatchLimit as String       : kSecMatchLimitOne
        ]
        
        var result: AnyObject?
        SecItemCopyMatching(query as CFDictionary, &result)
        
        guard let data = result as? Data else { return nil }
        return String(data: data, encoding: .utf8)
    }
    
    //MARK: - Delete()
    // Deletes a stored value from Keychain for a given key
    func delete(forKey key: String) {
        let query: [String: Any] = [
            kSecClass as String       : kSecClassGenericPassword,
            kSecAttrService as String : service,
            kSecAttrAccount as String : key
        ]
        SecItemDelete(query as CFDictionary)
    }
    
}

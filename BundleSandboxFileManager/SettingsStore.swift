//
//  SettingsStore.swift
//  BundleSandboxFileManager
//
//  Created by Toha Shilin on 20.11.25.
//
import KeychainSwift
import Foundation

final class SettingsStore {
    let keychainPath = KeychainSwift()
    let userDefaultsPath = UserDefaults.standard
    
    var isProtected: Bool {
        keychainPath.getData("password") != nil
    }

    func setPassword(_ password: String) {
        keychainPath.set(password, forKey: "password")
    }

    func checkPassword(_ password: String) -> Bool {
        if let data = keychainPath.getData("password") {
            return String(data: data, encoding: .utf8) == password
        }
        return false
    }

    func clearPassword() {
        keychainPath.delete("password")
    }
}

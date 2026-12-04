import Security

struct KeychainMigration5: KeychainMigration {
    static func run() throws {
        let status = SecItemUpdate(
            KeychainItem.encryptionKey.baseQuery as CFDictionary,
            [kSecAttrAccessible: kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly] as CFDictionary
        )
        guard [errSecSuccess, errSecItemNotFound].contains(status) else {
            throw KeychainError.unhandledError(status: status)
        }
    }
}

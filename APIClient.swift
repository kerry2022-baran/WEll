import Foundation

// well stores all settings locally and does not send journal data over the network.
final class LocalPreferences {
    static func bool(_ name: String) -> Bool { UserDefaults.standard.bool(forKey: "well.setting.\(name)") }
    static func set(_ value: Bool, _ name: String) { UserDefaults.standard.set(value, forKey: "well.setting.\(name)") }
}

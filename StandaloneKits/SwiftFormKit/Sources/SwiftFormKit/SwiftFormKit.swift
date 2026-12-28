import Foundation

/// Small, synchronous validators for form input. These checks are not account
/// verification, deliverability checks, or a substitute for server validation.
public enum FormRule {
    public static func nonBlank(_ value: String) -> Bool {
        !value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    /// Counts user-perceived Swift Characters, not bytes.
    public static func length(_ value: String, in range: ClosedRange<Int>) -> Bool {
        range.contains(value.count)
    }

    public static func oneOf<T: Equatable>(_ value: T, allowed: [T]) -> Bool {
        allowed.contains(value)
    }

    /// Deliberately conservative common email shape, not full RFC validation.
    public static func emailShape(_ value: String) -> Bool {
        guard !value.isEmpty, value.utf8.count <= 254,
              !value.unicodeScalars.contains(where: {
                  CharacterSet.whitespacesAndNewlines.contains($0) ||
                  CharacterSet.controlCharacters.contains($0)
              }) else { return false }
        let parts = value.split(separator: "@", omittingEmptySubsequences: false)
        guard parts.count == 2,
              !parts[0].isEmpty, parts[0].utf8.count <= 64 else { return false }
        let labels = parts[1].split(separator: ".", omittingEmptySubsequences: false)
        return labels.count >= 2 && labels.allSatisfy { label in
            guard !label.isEmpty, label.utf8.count <= 63,
                  label.first != "-", label.last != "-" else { return false }
            return label.utf8.allSatisfy { byte in
                (48...57).contains(byte) || (65...90).contains(byte) ||
                (97...122).contains(byte) || byte == 45
            }
        }
    }

    /// Checks international phone-number shape (+ followed by 2–15 ASCII digits).
    public static func internationalPhoneShape(_ value: String) -> Bool {
        let bytes = Array(value.utf8)
        guard (3...16).contains(bytes.count), bytes[0] == 43,
              (49...57).contains(bytes[1]) else { return false }
        return bytes.dropFirst().allSatisfy { (48...57).contains($0) }
    }
}

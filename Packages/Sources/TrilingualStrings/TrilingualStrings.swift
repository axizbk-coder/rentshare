import Foundation

public enum AppLanguage: String, CaseIterable, Hashable, Sendable {
    case uz, ru, en

    /// Accepts language tags such as uz-Latn-UZ, ru-RU and en_US.
    public init?(localeIdentifier: String) {
        let normalized = localeIdentifier
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .lowercased()
            .replacingOccurrences(of: "_", with: "-")
        guard let first = normalized.split(separator: "-", omittingEmptySubsequences: false).first,
              !first.isEmpty else { return nil }
        self.init(rawValue: String(first))
    }
}

/// A small, immutable translation value. Missing and blank translations are skipped.
/// This is not a substitute for locale-aware pluralization or grammatical formatting.
public struct LocalizedText: Equatable, Sendable {
    private let values: [AppLanguage: String]

    public init(uz: String? = nil, ru: String? = nil, en: String? = nil) {
        var result: [AppLanguage: String] = [:]
        if let uz { result[.uz] = uz }
        if let ru { result[.ru] = ru }
        if let en { result[.en] = en }
        values = result
    }

    /// Resolution order: preferred, fallback, Uzbek, Russian, English.
    /// The original text is preserved; nil means no nonblank translation exists.
    public func resolve(preferred: AppLanguage, fallback: AppLanguage = .en) -> String? {
        for language in [preferred, fallback, .uz, .ru, .en] {
            if let text = values[language],
               !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                return text
            }
        }
        return nil
    }

    public func resolve(localeIdentifier: String, fallback: AppLanguage = .en) -> String? {
        resolve(preferred: AppLanguage(localeIdentifier: localeIdentifier) ?? fallback,
                fallback: fallback)
    }
}

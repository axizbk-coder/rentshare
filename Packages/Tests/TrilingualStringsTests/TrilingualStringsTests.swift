import XCTest
import TrilingualStrings

final class TrilingualStringsTests: XCTestCase {
    func testLanguageTagsAndCase() {
        XCTAssertEqual(AppLanguage(localeIdentifier: "uz-Latn-UZ"), .uz)
        XCTAssertEqual(AppLanguage(localeIdentifier: "RU-ru"), .ru)
        XCTAssertEqual(AppLanguage(localeIdentifier: " en_US "), .en)
        XCTAssertNil(AppLanguage(localeIdentifier: "de-DE"))
        XCTAssertNil(AppLanguage(localeIdentifier: "-en"))
    }

    func testRequestedTranslationWins() {
        let text = LocalizedText(uz: "Salom", ru: "Привет", en: "Hello")
        XCTAssertEqual(text.resolve(preferred: .uz), "Salom")
        XCTAssertEqual(text.resolve(localeIdentifier: "ru-RU"), "Привет")
        XCTAssertEqual(text.resolve(preferred: .en), "Hello")
    }

    func testFallbackForUnsupportedLanguage() {
        let text = LocalizedText(uz: "Salom", en: "Hello")
        XCTAssertEqual(text.resolve(localeIdentifier: "de-DE"), "Hello")
        XCTAssertEqual(text.resolve(localeIdentifier: "de-DE", fallback: .uz), "Salom")
    }

    func testBlankPreferredTranslationIsSkipped() {
        let text = LocalizedText(uz: "Salom", ru: " \n", en: "Hello")
        XCTAssertEqual(text.resolve(preferred: .ru), "Hello")
    }

    func testFinalFallbackIsDeterministic() {
        let text = LocalizedText(uz: "Salom", ru: "Привет")
        XCTAssertEqual(text.resolve(preferred: .en), "Salom")
    }

    func testPreservesOriginalNonblankText() {
        let text = LocalizedText(uz: " Salom ")
        XCTAssertEqual(text.resolve(preferred: .uz), " Salom ")
    }

    func testMissingTranslationsReturnNil() {
        XCTAssertNil(LocalizedText().resolve(preferred: .en))
        XCTAssertNil(LocalizedText(uz: "   ", ru: "", en: "\t").resolve(preferred: .uz))
    }
}

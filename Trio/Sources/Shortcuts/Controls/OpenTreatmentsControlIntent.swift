import AppIntents

/// Set by the app at launch; the extension never runs perform().
enum ControlActionHandler {
    @MainActor static var openTreatments: (() -> Void)?
}

struct OpenTreatmentsControlIntent: AppIntent {
    static let title: LocalizedStringResource = "Open Treatments"
    static let description = IntentDescription("Opens the Treatments screen in Trio.")
    static let openAppWhenRun = true
    static let isDiscoverable = false // avoid a duplicate next to OpenTreatmentsIntent in Shortcuts

    @MainActor func perform() async throws -> some IntentResult {
        ControlActionHandler.openTreatments?()
        return .result()
    }
}

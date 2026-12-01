import AppIntents
import SwiftUI
import WidgetKit

@available(iOS 18.0, *) struct OpenTreatmentsControl: ControlWidget {
    static let kind = "OpenTreatmentsControl"

    var body: some ControlWidgetConfiguration {
        StaticControlConfiguration(kind: Self.kind) {
            ControlWidgetButton(action: OpenTreatmentsControlIntent()) {
                Label("Treatments", systemImage: "plus.circle.fill")
            }
        }
        .displayName("Open Treatments")
        .description("Opens the Treatments screen in Trio.")
    }
}

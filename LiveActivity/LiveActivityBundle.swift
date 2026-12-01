import SwiftUI
import WidgetKit

@main struct LiveActivityBundle: WidgetBundle {
    var body: some Widget {
        LiveActivity()
        if #available(iOS 18.0, *) {
            OpenTreatmentsControl()
        }
        #if canImport(AlarmKit)
            if #available(iOS 26.0, *) {
                MealTimeReminderWidget()
            }
        #endif
    }
}

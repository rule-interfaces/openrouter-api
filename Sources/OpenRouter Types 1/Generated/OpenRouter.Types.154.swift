public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurrentTimeReminderItem: Hashable, Sendable, JSON.Coded {
        public var currentTime: String
        public var id: String
        public let type: OpenRouter.CurrentTimeReminderItem.TypeValue

        public init(currentTime: String, id: String) {
            self.currentTime = currentTime
            self.id = id
            self.type = .currentTimeReminder
        }

        private init(currentTime: String, id: String, type: OpenRouter.CurrentTimeReminderItem.TypeValue) {
            self.currentTime = currentTime
            self.id = id
            self.type = type
        }
    }
}

extension OpenRouter.CurrentTimeReminderItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.CurrentTimeReminderItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case currentTimeReminder = "current_time_reminder"
    }
}

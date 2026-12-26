public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatetimeServerToolConfig: Hashable, Sendable, JSON.Coded {
        public var timezone: String?

        public init(timezone: String? = nil) {
            self.timezone = timezone
        }
    }
}

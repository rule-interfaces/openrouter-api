public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyDataPolicyZdrRequired: Hashable, Sendable, JSON.Coded {
        public var anthropic: Bool
        public var google: Bool
        public var openai: Bool
        public var other: Bool
        public var xai: Bool

        public init(anthropic: Bool, google: Bool, openai: Bool, other: Bool, xai: Bool) {
            self.anthropic = anthropic
            self.google = google
            self.openai = openai
            self.other = other
            self.xai = xai
        }
    }
}

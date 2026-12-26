public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyTag: Hashable, Sendable, JSON.Coded {
        public var allowedValues: [String]
        public var isValuesLocked: Bool
        public var key: String

        public init(allowedValues: [String], isValuesLocked: Bool, key: String) {
            self.allowedValues = allowedValues
            self.isValuesLocked = isValuesLocked
            self.key = key
        }
    }
}

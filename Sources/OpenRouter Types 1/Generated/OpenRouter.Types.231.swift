public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchImageGenerationMissingImage: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var message: String

        public init(index: Int64, message: String) {
            self.index = index
            self.message = message
        }
    }
}

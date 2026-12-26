public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArmorRule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var instructions: String
        public var name: String?
        public var threshold: Double?

        public init(id: String, instructions: String, name: String? = nil, threshold: Double? = nil) {
            self.id = id
            self.instructions = instructions
            self.name = name
            self.threshold = threshold
        }
    }
}

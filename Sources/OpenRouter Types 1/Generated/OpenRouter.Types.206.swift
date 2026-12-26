public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenerationLayerBoundingBox: Hashable, Sendable, JSON.Coded {
        public var absolute: [Int64]
        public var normalized: [Int64]

        public init(absolute: [Int64], normalized: [Int64]) {
            self.absolute = absolute
            self.normalized = normalized
        }
    }
}

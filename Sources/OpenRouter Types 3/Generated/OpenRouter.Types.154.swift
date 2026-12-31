public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsNativeEvidenceSource: Hashable, Sendable, JSON.Coded {
        public var message: Int64
        public var block: Int64?
        public var end: Int64?
        public var path: [OpenRouter.DecisionsNativePathSegment]?
        public var start: Int64?

        public init(message: Int64, block: Int64? = nil, end: Int64? = nil, path: [OpenRouter.DecisionsNativePathSegment]? = nil, start: Int64? = nil) {
            self.message = message
            self.block = block
            self.end = end
            self.path = path
            self.start = start
        }
    }
}

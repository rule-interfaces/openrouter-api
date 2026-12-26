public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenResponsesErrorMetadata: Hashable, Sendable, JSON.Coded {
        public var alignment: OpenRouter.OpenResponsesErrorMetadata.Alignment?

        public init(alignment: OpenRouter.OpenResponsesErrorMetadata.Alignment? = nil) {
            self.alignment = alignment
        }
    }
}

extension OpenRouter.OpenResponsesErrorMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alignment: Hashable, Sendable, JSON.Coded {
        public var calls: [OpenRouter.AlignmentCallRecord]
        public var rejected: OpenRouter.AlignmentRejected?

        public init(calls: [OpenRouter.AlignmentCallRecord], rejected: OpenRouter.AlignmentRejected? = nil) {
            self.calls = calls
            self.rejected = rejected
        }
    }
}

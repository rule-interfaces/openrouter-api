public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alignment: Hashable, Sendable, JSON.Coded {
        public var calls: [OpenRouter.AlignmentCallRecord]

        public init(calls: [OpenRouter.AlignmentCallRecord]) {
            self.calls = calls
        }
    }
}

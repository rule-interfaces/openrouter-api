public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchCallOperationDiffDeltaEvent: Hashable, Sendable, JSON.Coded {
        public var delta: String
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.ApplyPatchCallOperationDiffDeltaEvent.TypeValue

        public init(delta: String, itemId: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.delta = delta
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseApplyPatchCallOperationDiffDelta
        }

        private init(delta: String, itemId: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.ApplyPatchCallOperationDiffDeltaEvent.TypeValue) {
            self.delta = delta
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.ApplyPatchCallOperationDiffDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ApplyPatchCallOperationDiffDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseApplyPatchCallOperationDiffDelta = "response.apply_patch_call_operation_diff.delta"
    }
}

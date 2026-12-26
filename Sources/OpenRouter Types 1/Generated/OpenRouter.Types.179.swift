public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchCallOperationDiffDoneEvent: Hashable, Sendable, JSON.Coded {
        public var diff: String
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.ApplyPatchCallOperationDiffDoneEvent.TypeValue

        public init(diff: String, itemId: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.diff = diff
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseApplyPatchCallOperationDiffDone
        }

        private init(diff: String, itemId: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.ApplyPatchCallOperationDiffDoneEvent.TypeValue) {
            self.diff = diff
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.ApplyPatchCallOperationDiffDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ApplyPatchCallOperationDiffDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseApplyPatchCallOperationDiffDone = "response.apply_patch_call_operation_diff.done"
    }
}

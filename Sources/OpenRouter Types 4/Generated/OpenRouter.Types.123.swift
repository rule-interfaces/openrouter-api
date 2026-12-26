public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputApplyPatchCallItem: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var id: String
        public var operation: OpenRouter.ApplyPatchCallOperation
        public var status: OpenRouter.OutputApplyPatchCallItem.Status
        public let type: OpenRouter.OutputApplyPatchCallItem.TypeValue

        public init(callId: String, id: String, operation: OpenRouter.ApplyPatchCallOperation, status: OpenRouter.OutputApplyPatchCallItem.Status) {
            self.callId = callId
            self.id = id
            self.operation = operation
            self.status = status
            self.type = .applyPatchCall
        }

        private init(
            callId: String,
            id: String,
            operation: OpenRouter.ApplyPatchCallOperation,
            status: OpenRouter.OutputApplyPatchCallItem.Status,
            type: OpenRouter.OutputApplyPatchCallItem.TypeValue
        ) {
            self.callId = callId
            self.id = id
            self.operation = operation
            self.status = status
            self.type = type
        }
    }
}

extension OpenRouter.OutputApplyPatchCallItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OutputApplyPatchCallItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputApplyPatchCallItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case other(String)
    }
}

extension OpenRouter.OutputApplyPatchCallItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatchCall = "apply_patch_call"
    }
}

public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchCallItem: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var operation: OpenRouter.ApplyPatchCallOperation
        public var status: OpenRouter.ApplyPatchCallItem.Status
        public let type: OpenRouter.ApplyPatchCallItem.TypeValue
        public var id: String?

        public init(callId: String, operation: OpenRouter.ApplyPatchCallOperation, status: OpenRouter.ApplyPatchCallItem.Status, id: String? = nil) {
            self.callId = callId
            self.operation = operation
            self.status = status
            self.id = id
            self.type = .applyPatchCall
        }

        private init(callId: String, operation: OpenRouter.ApplyPatchCallOperation, status: OpenRouter.ApplyPatchCallItem.Status, type: OpenRouter.ApplyPatchCallItem.TypeValue, id: String?) {
            self.callId = callId
            self.operation = operation
            self.status = status
            self.type = type
            self.id = id
        }
    }
}

extension OpenRouter.ApplyPatchCallItem.Status {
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

extension OpenRouter.ApplyPatchCallItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ApplyPatchCallItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case other(String)
    }
}

extension OpenRouter.ApplyPatchCallItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatchCall = "apply_patch_call"
    }
}

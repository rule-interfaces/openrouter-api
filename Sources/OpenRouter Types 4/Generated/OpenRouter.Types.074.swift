public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputApplyPatchServerToolItem: Hashable, Sendable, JSON.Coded {
        public var status: OpenRouter.OutputApplyPatchServerToolItem.Status
        public let type: OpenRouter.OutputApplyPatchServerToolItem.TypeValue
        public var callId: String?
        public var error: String?
        public var id: String?
        public var operation: OpenRouter.ApplyPatchCallOperation?

        public init(status: OpenRouter.OutputApplyPatchServerToolItem.Status, callId: String? = nil, error: String? = nil, id: String? = nil, operation: OpenRouter.ApplyPatchCallOperation? = nil) {
            self.status = status
            self.callId = callId
            self.error = error
            self.id = id
            self.operation = operation
            self.type = .openrouterApplyPatch
        }

        private init(
            status: OpenRouter.OutputApplyPatchServerToolItem.Status,
            type: OpenRouter.OutputApplyPatchServerToolItem.TypeValue,
            callId: String?,
            error: String?,
            id: String?,
            operation: OpenRouter.ApplyPatchCallOperation?
        ) {
            self.status = status
            self.type = type
            self.callId = callId
            self.error = error
            self.id = id
            self.operation = operation
        }
    }
}

extension OpenRouter.OutputApplyPatchServerToolItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OutputApplyPatchServerToolItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputApplyPatchServerToolItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case failed
        case other(String)
    }
}

extension OpenRouter.OutputApplyPatchServerToolItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterApplyPatch = "openrouter:apply_patch"
    }
}

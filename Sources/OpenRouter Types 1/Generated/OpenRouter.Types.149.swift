public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchCallOutputItem: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var status: OpenRouter.ApplyPatchCallOutputItem.Status
        public let type: OpenRouter.ApplyPatchCallOutputItem.TypeValue
        public var id: String?
        public var output: String?

        public init(callId: String, status: OpenRouter.ApplyPatchCallOutputItem.Status, id: String? = nil, output: String? = nil) {
            self.callId = callId
            self.status = status
            self.id = id
            self.output = output
            self.type = .applyPatchCallOutput
        }

        private init(callId: String, status: OpenRouter.ApplyPatchCallOutputItem.Status, type: OpenRouter.ApplyPatchCallOutputItem.TypeValue, id: String?, output: String?) {
            self.callId = callId
            self.status = status
            self.type = type
            self.id = id
            self.output = output
        }
    }
}

extension OpenRouter.ApplyPatchCallOutputItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ApplyPatchCallOutputItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ApplyPatchCallOutputItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case failed
        case other(String)
    }
}

extension OpenRouter.ApplyPatchCallOutputItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatchCallOutput = "apply_patch_call_output"
    }
}

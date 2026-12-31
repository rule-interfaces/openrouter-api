public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputItemApplyPatchCall: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var id: String
        public var operation: OpenRouter.OutputItemApplyPatchCall.Operation
        public var status: OpenRouter.OutputItemApplyPatchCall.Status
        public let type: OpenRouter.OutputItemApplyPatchCall.TypeValue
        public var createdBy: String?

        public init(callId: String, id: String, operation: OpenRouter.OutputItemApplyPatchCall.Operation, status: OpenRouter.OutputItemApplyPatchCall.Status, createdBy: String? = nil) {
            self.callId = callId
            self.id = id
            self.operation = operation
            self.status = status
            self.createdBy = createdBy
            self.type = .applyPatchCall
        }

        private init(
            callId: String,
            id: String,
            operation: OpenRouter.OutputItemApplyPatchCall.Operation,
            status: OpenRouter.OutputItemApplyPatchCall.Status,
            type: OpenRouter.OutputItemApplyPatchCall.TypeValue,
            createdBy: String?
        ) {
            self.callId = callId
            self.id = id
            self.operation = operation
            self.status = status
            self.type = type
            self.createdBy = createdBy
        }
    }
}

extension OpenRouter.OutputItemApplyPatchCall.Operation {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("create_file") { return .applyPatchCreateFileOperation(try OpenRouter.ApplyPatchCreateFileOperation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("update_file") { return .applyPatchUpdateFileOperation(try OpenRouter.ApplyPatchUpdateFileOperation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("delete_file") { return .applyPatchDeleteFileOperation(try OpenRouter.ApplyPatchDeleteFileOperation.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .applyPatchCreateFileOperation(let value): try OpenRouter.ApplyPatchCreateFileOperation.coder.json(value)
                case .applyPatchUpdateFileOperation(let value): try OpenRouter.ApplyPatchUpdateFileOperation.coder.json(value)
                case .applyPatchDeleteFileOperation(let value): try OpenRouter.ApplyPatchDeleteFileOperation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.OutputItemApplyPatchCall.Status {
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

extension OpenRouter.OutputItemApplyPatchCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputItemApplyPatchCall {
    public enum Operation: Hashable, Sendable, JSON.Coded {
        indirect case applyPatchCreateFileOperation(OpenRouter.ApplyPatchCreateFileOperation)
        indirect case applyPatchUpdateFileOperation(OpenRouter.ApplyPatchUpdateFileOperation)
        indirect case applyPatchDeleteFileOperation(OpenRouter.ApplyPatchDeleteFileOperation)
        case other(JSON)
    }
}

extension OpenRouter.OutputItemApplyPatchCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case other(String)
    }
}

extension OpenRouter.OutputItemApplyPatchCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatchCall = "apply_patch_call"
    }
}

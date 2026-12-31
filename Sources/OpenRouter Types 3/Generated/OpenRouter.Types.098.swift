public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputCodeInterpreterCallItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: OpenRouter.OutputCodeInterpreterCallItem.Status
        public let type: OpenRouter.OutputCodeInterpreterCallItem.TypeValue
        public var code: String?
        public var containerId: String?
        public var outputs: [OpenRouter.OutputCodeInterpreterCallItem.Outputs]?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String,
            status: OpenRouter.OutputCodeInterpreterCallItem.Status,
            code: String? = nil,
            containerId: String? = nil,
            outputs: [OpenRouter.OutputCodeInterpreterCallItem.Outputs]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.status = status
            self.code = code
            self.containerId = containerId
            self.outputs = outputs
            self.additional = additional
            self.type = .codeInterpreterCall
        }

        private init(
            id: String,
            status: OpenRouter.OutputCodeInterpreterCallItem.Status,
            type: OpenRouter.OutputCodeInterpreterCallItem.TypeValue,
            code: String?,
            containerId: String?,
            outputs: [OpenRouter.OutputCodeInterpreterCallItem.Outputs]?,
            additional: [String: JSON]
        ) {
            self.id = id
            self.status = status
            self.type = type
            self.code = code
            self.containerId = containerId
            self.outputs = outputs
            self.additional = additional
        }
    }
}

extension OpenRouter.OutputCodeInterpreterCallItem.Outputs {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("logs") { return .codeInterpreterLogsOutput(try OpenRouter.CodeInterpreterLogsOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image") { return .codeInterpreterImageOutput(try OpenRouter.CodeInterpreterImageOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file") { return .codeInterpreterFileOutput(try OpenRouter.CodeInterpreterFileOutput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .codeInterpreterLogsOutput(let value): try OpenRouter.CodeInterpreterLogsOutput.coder.json(value)
                case .codeInterpreterImageOutput(let value): try OpenRouter.CodeInterpreterImageOutput.coder.json(value)
                case .codeInterpreterFileOutput(let value): try OpenRouter.CodeInterpreterFileOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.OutputCodeInterpreterCallItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            case "interpreting": .interpreting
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
        case .interpreting: "interpreting"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OutputCodeInterpreterCallItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputCodeInterpreterCallItem {
    public enum Outputs: Hashable, Sendable, JSON.Coded {
        indirect case codeInterpreterLogsOutput(OpenRouter.CodeInterpreterLogsOutput)
        indirect case codeInterpreterImageOutput(OpenRouter.CodeInterpreterImageOutput)
        indirect case codeInterpreterFileOutput(OpenRouter.CodeInterpreterFileOutput)
        case other(JSON)
    }
}

extension OpenRouter.OutputCodeInterpreterCallItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case interpreting
        case failed
        case other(String)
    }
}

extension OpenRouter.OutputCodeInterpreterCallItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeInterpreterCall = "code_interpreter_call"
    }
}

public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoReadCallOutputItem: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let execution: OpenRouter.VideoReadCallOutputItem.Execution
        public var output: OpenRouter.VideoReadCallOutputItem.Output
        public let status: OpenRouter.VideoReadCallOutputItem.Status
        public let type: OpenRouter.VideoReadCallOutputItem.TypeValue
        public var id: String?
        @Rest
        public var additional: [String: JSON]

        public init(callId: String, output: OpenRouter.VideoReadCallOutputItem.Output, id: String? = nil, additional: [String: JSON] = [:]) {
            self.callId = callId
            self.output = output
            self.id = id
            self.additional = additional
            self.execution = .client
            self.status = .completed
            self.type = .videoReadCallOutput
        }

        private init(
            callId: String,
            execution: OpenRouter.VideoReadCallOutputItem.Execution,
            output: OpenRouter.VideoReadCallOutputItem.Output,
            status: OpenRouter.VideoReadCallOutputItem.Status,
            type: OpenRouter.VideoReadCallOutputItem.TypeValue,
            id: String?,
            additional: [String: JSON]
        ) {
            self.callId = callId
            self.execution = execution
            self.output = output
            self.status = status
            self.type = type
            self.id = id
            self.additional = additional
        }
    }
}

extension OpenRouter.VideoReadCallOutputItem.Execution {
    public var description: String { rawValue }
}

extension OpenRouter.VideoReadCallOutputItem.Output {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .videoReadResult(try OpenRouter.VideoReadResult.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .videoReadResult(let value): try OpenRouter.VideoReadResult.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.VideoReadCallOutputItem.Status {
    public var description: String { rawValue }
}

extension OpenRouter.VideoReadCallOutputItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.VideoReadCallOutputItem {
    public enum Execution: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case client
    }
}

extension OpenRouter.VideoReadCallOutputItem {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case videoReadResult(OpenRouter.VideoReadResult)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.VideoReadCallOutputItem {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case completed
    }
}

extension OpenRouter.VideoReadCallOutputItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoReadCallOutput = "video_read_call_output"
    }
}

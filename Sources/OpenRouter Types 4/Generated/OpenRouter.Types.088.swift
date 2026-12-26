public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoMetadataCallOutputItem: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let execution: OpenRouter.VideoMetadataCallOutputItem.Execution
        public var output: OpenRouter.VideoMetadataCallOutputItem.Output
        public let type: OpenRouter.VideoMetadataCallOutputItem.TypeValue
        public var id: String?
        @Rest
        public var additional: [String: JSON]

        public init(callId: String, output: OpenRouter.VideoMetadataCallOutputItem.Output, id: String? = nil, additional: [String: JSON] = [:]) {
            self.callId = callId
            self.output = output
            self.id = id
            self.additional = additional
            self.execution = .client
            self.type = .videoMetadataCallOutput
        }

        private init(
            callId: String,
            execution: OpenRouter.VideoMetadataCallOutputItem.Execution,
            output: OpenRouter.VideoMetadataCallOutputItem.Output,
            type: OpenRouter.VideoMetadataCallOutputItem.TypeValue,
            id: String?,
            additional: [String: JSON]
        ) {
            self.callId = callId
            self.execution = execution
            self.output = output
            self.type = type
            self.id = id
            self.additional = additional
        }
    }
}

extension OpenRouter.VideoMetadataCallOutputItem.Execution {
    public var description: String { rawValue }
}

extension OpenRouter.VideoMetadataCallOutputItem.Output {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenRouter.has(json, ["duration_seconds", "width", "height", "has_audio"]) { return .videoMetadata(try OpenRouter.VideoMetadata.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .videoMetadata(let value): try OpenRouter.VideoMetadata.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.VideoMetadataCallOutputItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.VideoMetadataCallOutputItem {
    public enum Execution: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case client
    }
}

extension OpenRouter.VideoMetadataCallOutputItem {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case videoMetadata(OpenRouter.VideoMetadata)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.VideoMetadataCallOutputItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoMetadataCallOutput = "video_metadata_call_output"
    }
}

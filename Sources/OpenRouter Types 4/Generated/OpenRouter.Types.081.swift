public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionCallOutputItem: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var output: OpenRouter.FunctionCallOutputItem.Output
        public let type: OpenRouter.FunctionCallOutputItem.TypeValue
        public var id: String?
        public var status: OpenRouter.FunctionCallOutputItem.Status?

        public init(callId: String, output: OpenRouter.FunctionCallOutputItem.Output, id: String? = nil, status: OpenRouter.FunctionCallOutputItem.Status? = nil) {
            self.callId = callId
            self.output = output
            self.id = id
            self.status = status
            self.type = .functionCallOutput
        }

        private init(
            callId: String,
            output: OpenRouter.FunctionCallOutputItem.Output,
            type: OpenRouter.FunctionCallOutputItem.TypeValue,
            id: String?,
            status: OpenRouter.FunctionCallOutputItem.Status?
        ) {
            self.callId = callId
            self.output = output
            self.type = type
            self.id = id
            self.status = status
        }
    }
}

extension OpenRouter.FunctionCallOutputItem.Output.List.InputImage.Detail {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "high": .high
            case "low": .low
            case "original": .original
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .high: "high"
        case .low: "low"
        case .original: "original"
        case .other(let value): value
        }
    }
}

extension OpenRouter.FunctionCallOutputItem.Output.List.InputImage.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FunctionCallOutputItem.Output.List.InputImage {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case high
        case low
        case original
        case other(String)
    }
}

extension OpenRouter.FunctionCallOutputItem.Output.List.InputImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputImage = "input_image"
    }
}

extension OpenRouter.FunctionCallOutputItem.Output.List {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .inputText(try OpenRouter.InputText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .inputImage(try OpenRouter.FunctionCallOutputItem.Output.List.InputImage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_video") { return .inputVideo(try OpenRouter.InputVideo.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .inputFile(try OpenRouter.InputFile.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_audio") { return .inputAudio(try OpenRouter.InputAudio.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inputText(let value): try OpenRouter.InputText.coder.json(value)
                case .inputImage(let value): try OpenRouter.FunctionCallOutputItem.Output.List.InputImage.coder.json(value)
                case .inputFile(let value): try OpenRouter.InputFile.coder.json(value)
                case .inputAudio(let value): try OpenRouter.InputAudio.coder.json(value)
                case .inputVideo(let value): try OpenRouter.InputVideo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.FunctionCallOutputItem.Output.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputImage: Hashable, Sendable, JSON.Coded {
        public var detail: OpenRouter.FunctionCallOutputItem.Output.List.InputImage.Detail
        public let type: OpenRouter.FunctionCallOutputItem.Output.List.InputImage.TypeValue
        public var fileId: String?
        public var imageUrl: String?
        public var promptCacheBreakpoint: OpenRouter.PromptCacheBreakpoint?

        public init(
            detail: OpenRouter.FunctionCallOutputItem.Output.List.InputImage.Detail,
            fileId: String? = nil,
            imageUrl: String? = nil,
            promptCacheBreakpoint: OpenRouter.PromptCacheBreakpoint? = nil
        ) {
            self.detail = detail
            self.fileId = fileId
            self.imageUrl = imageUrl
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputImage
        }

        private init(
            detail: OpenRouter.FunctionCallOutputItem.Output.List.InputImage.Detail,
            type: OpenRouter.FunctionCallOutputItem.Output.List.InputImage.TypeValue,
            fileId: String?,
            imageUrl: String?,
            promptCacheBreakpoint: OpenRouter.PromptCacheBreakpoint?
        ) {
            self.detail = detail
            self.type = type
            self.fileId = fileId
            self.imageUrl = imageUrl
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenRouter.FunctionCallOutputItem.Output {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenRouter.FunctionCallOutputItem.Output.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenRouter.FunctionCallOutputItem.Output.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.FunctionCallOutputItem.Output {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case inputText(OpenRouter.InputText)
        indirect case inputImage(OpenRouter.FunctionCallOutputItem.Output.List.InputImage)
        indirect case inputFile(OpenRouter.InputFile)
        indirect case inputAudio(OpenRouter.InputAudio)
        indirect case inputVideo(OpenRouter.InputVideo)
        case other(JSON)
    }
}

extension OpenRouter.FunctionCallOutputItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenRouter.FunctionCallOutputItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FunctionCallOutputItem {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenRouter.FunctionCallOutputItem.Output.List])
        case other(JSON)
    }
}

extension OpenRouter.FunctionCallOutputItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.FunctionCallOutputItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCallOutput = "function_call_output"
    }
}

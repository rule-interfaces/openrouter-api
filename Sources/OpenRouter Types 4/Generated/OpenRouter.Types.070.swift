public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EasyInputMessage: Hashable, Sendable, JSON.Coded {
        public var role: OpenRouter.EasyInputMessage.Role
        public var content: OpenRouter.EasyInputMessage.Content?
        public var phase: OpenRouter.EasyInputMessage.Phase?
        public var type: String?

        public init(role: OpenRouter.EasyInputMessage.Role, content: OpenRouter.EasyInputMessage.Content? = nil, phase: OpenRouter.EasyInputMessage.Phase? = nil, type: String? = nil) {
            self.role = role
            self.content = content
            self.phase = phase
            self.type = type
        }
    }
}

extension OpenRouter.EasyInputMessage.Content.List.InputImage.Detail {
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

extension OpenRouter.EasyInputMessage.Content.List.InputImage.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.EasyInputMessage.Content.List.InputImage {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case high
        case low
        case original
        case other(String)
    }
}

extension OpenRouter.EasyInputMessage.Content.List.InputImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputImage = "input_image"
    }
}

extension OpenRouter.EasyInputMessage.Content.List {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["execution"] == .string("client") && json["type"] == .string("input_video_reference") {
                    return .inputVideoReference(try OpenRouter.InputVideoReference.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("input_text") { return .inputText(try OpenRouter.InputText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .inputImage(try OpenRouter.EasyInputMessage.Content.List.InputImage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_video") { return .inputVideo(try OpenRouter.InputVideo.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .inputFile(try OpenRouter.InputFile.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_audio") { return .inputAudio(try OpenRouter.InputAudio.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inputText(let value): try OpenRouter.InputText.coder.json(value)
                case .inputImage(let value): try OpenRouter.EasyInputMessage.Content.List.InputImage.coder.json(value)
                case .inputFile(let value): try OpenRouter.InputFile.coder.json(value)
                case .inputAudio(let value): try OpenRouter.InputAudio.coder.json(value)
                case .inputVideo(let value): try OpenRouter.InputVideo.coder.json(value)
                case .inputVideoReference(let value): try OpenRouter.InputVideoReference.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.EasyInputMessage.Content.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputImage: Hashable, Sendable, JSON.Coded {
        public var detail: OpenRouter.EasyInputMessage.Content.List.InputImage.Detail
        public let type: OpenRouter.EasyInputMessage.Content.List.InputImage.TypeValue
        public var fileId: String?
        public var imageUrl: String?
        public var promptCacheBreakpoint: OpenRouter.PromptCacheBreakpoint?

        public init(
            detail: OpenRouter.EasyInputMessage.Content.List.InputImage.Detail,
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
            detail: OpenRouter.EasyInputMessage.Content.List.InputImage.Detail,
            type: OpenRouter.EasyInputMessage.Content.List.InputImage.TypeValue,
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

extension OpenRouter.EasyInputMessage.Content {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(OpenRouter.EasyInputMessage.Content.List.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(OpenRouter.EasyInputMessage.Content.List.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.EasyInputMessage.Content {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case inputText(OpenRouter.InputText)
        indirect case inputImage(OpenRouter.EasyInputMessage.Content.List.InputImage)
        indirect case inputFile(OpenRouter.InputFile)
        indirect case inputAudio(OpenRouter.InputAudio)
        indirect case inputVideo(OpenRouter.InputVideo)
        indirect case inputVideoReference(OpenRouter.InputVideoReference)
        case other(JSON)
    }
}

extension OpenRouter.EasyInputMessage.Phase {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("commentary")].contains(json) { return .commentary(try String.coder.parse(json: json)) }
                if json.isString && [.string("final_answer")].contains(json) { return .finalAnswer(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .commentary(let value): try String.coder.json(value)
                case .finalAnswer(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.EasyInputMessage.Role {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("user")].contains(json) { return .user(try String.coder.parse(json: json)) }
                if json.isString && [.string("system")].contains(json) { return .system(try String.coder.parse(json: json)) }
                if json.isString && [.string("assistant")].contains(json) { return .assistant(try String.coder.parse(json: json)) }
                if json.isString && [.string("developer")].contains(json) { return .developer(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try String.coder.json(value)
                case .system(let value): try String.coder.json(value)
                case .assistant(let value): try String.coder.json(value)
                case .developer(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.EasyInputMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case list([OpenRouter.EasyInputMessage.Content.List])
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.EasyInputMessage {
    public enum Phase: Hashable, Sendable, JSON.Coded {
        indirect case commentary(String)
        indirect case finalAnswer(String)
        case other(JSON)
    }
}

extension OpenRouter.EasyInputMessage {
    public enum Role: Hashable, Sendable, JSON.Coded {
        indirect case user(String)
        indirect case system(String)
        indirect case assistant(String)
        indirect case developer(String)
        case other(JSON)
    }
}

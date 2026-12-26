public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum ModelOutputModalityV2: Hashable, Sendable, JSON.Coded {
        indirect case text(OpenRouter.ModelOutputModalityV2.Text)
        indirect case image(OpenRouter.ModelOutputModalityV2.Image)
        indirect case video(OpenRouter.ModelOutputModalityV2.Video)
        indirect case speech(OpenRouter.ModelOutputModalityV2.Speech)
        indirect case transcription(OpenRouter.ModelOutputModalityV2.Transcription)
        indirect case embeddings(OpenRouter.ModelOutputModalityV2.Embeddings)
        indirect case rerank(OpenRouter.ModelOutputModalityV2.Rerank)
        indirect case decisions(OpenRouter.ModelOutputModalityV2.Decisions)
        indirect case audio(OpenRouter.ModelOutputModalityV2.Audio)
        case other(JSON)
    }
}

extension OpenRouter.ModelOutputModalityV2.Text.MaxLength.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "second": .second
            case "pixel": .pixel
            case "byte": .byte
            case "token": .token
            case "character": .character
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .second: "second"
        case .pixel: "pixel"
        case .byte: "byte"
        case .token: "token"
        case .character: "character"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelOutputModalityV2.Text.MaxLength {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case second
        case pixel
        case byte
        case token
        case character
        case other(String)
    }
}

extension OpenRouter.ModelOutputModalityV2.Text.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelOutputModalityV2.Text {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxLength: Hashable, Sendable, JSON.Coded {
        public var value: Int64
        public var unit: OpenRouter.ModelOutputModalityV2.Text.MaxLength.Unit?

        public init(value: Int64, unit: OpenRouter.ModelOutputModalityV2.Text.MaxLength.Unit? = nil) {
            self.value = value
            self.unit = unit
        }
    }
}

extension OpenRouter.ModelOutputModalityV2.Text {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension OpenRouter.ModelOutputModalityV2.Image.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelOutputModalityV2.Image {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case image
    }
}

extension OpenRouter.ModelOutputModalityV2.Video.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelOutputModalityV2.Video {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case video
    }
}

extension OpenRouter.ModelOutputModalityV2.Speech.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelOutputModalityV2.Speech {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case speech
    }
}

extension OpenRouter.ModelOutputModalityV2.Transcription.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelOutputModalityV2.Transcription {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transcription
    }
}

extension OpenRouter.ModelOutputModalityV2.Embeddings.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelOutputModalityV2.Embeddings {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case embeddings
    }
}

extension OpenRouter.ModelOutputModalityV2.Rerank.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelOutputModalityV2.Rerank {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rerank
    }
}

extension OpenRouter.ModelOutputModalityV2.Decisions.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelOutputModalityV2.Decisions {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case decisions
    }
}

extension OpenRouter.ModelOutputModalityV2.Audio.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelOutputModalityV2.Audio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audio
    }
}

extension OpenRouter.ModelOutputModalityV2 {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .text(try OpenRouter.ModelOutputModalityV2.Text.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image") { return .image(try OpenRouter.ModelOutputModalityV2.Image.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("video") { return .video(try OpenRouter.ModelOutputModalityV2.Video.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("speech") { return .speech(try OpenRouter.ModelOutputModalityV2.Speech.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("transcription") { return .transcription(try OpenRouter.ModelOutputModalityV2.Transcription.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("embeddings") { return .embeddings(try OpenRouter.ModelOutputModalityV2.Embeddings.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("rerank") { return .rerank(try OpenRouter.ModelOutputModalityV2.Rerank.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("decisions") { return .decisions(try OpenRouter.ModelOutputModalityV2.Decisions.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("audio") { return .audio(try OpenRouter.ModelOutputModalityV2.Audio.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try OpenRouter.ModelOutputModalityV2.Text.coder.json(value)
                case .image(let value): try OpenRouter.ModelOutputModalityV2.Image.coder.json(value)
                case .video(let value): try OpenRouter.ModelOutputModalityV2.Video.coder.json(value)
                case .speech(let value): try OpenRouter.ModelOutputModalityV2.Speech.coder.json(value)
                case .transcription(let value): try OpenRouter.ModelOutputModalityV2.Transcription.coder.json(value)
                case .embeddings(let value): try OpenRouter.ModelOutputModalityV2.Embeddings.coder.json(value)
                case .rerank(let value): try OpenRouter.ModelOutputModalityV2.Rerank.coder.json(value)
                case .decisions(let value): try OpenRouter.ModelOutputModalityV2.Decisions.coder.json(value)
                case .audio(let value): try OpenRouter.ModelOutputModalityV2.Audio.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ModelOutputModalityV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var supportedParameters: [String: OpenRouter.ParameterDescriptor]
        public let type: OpenRouter.ModelOutputModalityV2.Text.TypeValue
        public var maxLength: OpenRouter.ModelOutputModalityV2.Text.MaxLength?
        public var passthroughParameters: [String: OpenRouter.ParameterDescriptor]?
        public var streaming: Bool?

        public init(
            supportedParameters: [String: OpenRouter.ParameterDescriptor],
            maxLength: OpenRouter.ModelOutputModalityV2.Text.MaxLength? = nil,
            passthroughParameters: [String: OpenRouter.ParameterDescriptor]? = nil,
            streaming: Bool? = nil
        ) {
            self.supportedParameters = supportedParameters
            self.maxLength = maxLength
            self.passthroughParameters = passthroughParameters
            self.streaming = streaming
            self.type = .text
        }

        private init(
            supportedParameters: [String: OpenRouter.ParameterDescriptor],
            type: OpenRouter.ModelOutputModalityV2.Text.TypeValue,
            maxLength: OpenRouter.ModelOutputModalityV2.Text.MaxLength?,
            passthroughParameters: [String: OpenRouter.ParameterDescriptor]?,
            streaming: Bool?
        ) {
            self.supportedParameters = supportedParameters
            self.type = type
            self.maxLength = maxLength
            self.passthroughParameters = passthroughParameters
            self.streaming = streaming
        }
    }
}

extension OpenRouter.ModelOutputModalityV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Image: Hashable, Sendable, JSON.Coded {
        public var supportedParameters: [String: OpenRouter.ParameterDescriptor]
        public let type: OpenRouter.ModelOutputModalityV2.Image.TypeValue
        public var passthroughParameters: [String: OpenRouter.ParameterDescriptor]?
        public var streaming: Bool?

        public init(supportedParameters: [String: OpenRouter.ParameterDescriptor], passthroughParameters: [String: OpenRouter.ParameterDescriptor]? = nil, streaming: Bool? = nil) {
            self.supportedParameters = supportedParameters
            self.passthroughParameters = passthroughParameters
            self.streaming = streaming
            self.type = .image
        }

        private init(
            supportedParameters: [String: OpenRouter.ParameterDescriptor],
            type: OpenRouter.ModelOutputModalityV2.Image.TypeValue,
            passthroughParameters: [String: OpenRouter.ParameterDescriptor]?,
            streaming: Bool?
        ) {
            self.supportedParameters = supportedParameters
            self.type = type
            self.passthroughParameters = passthroughParameters
            self.streaming = streaming
        }
    }
}

extension OpenRouter.ModelOutputModalityV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Video: Hashable, Sendable, JSON.Coded {
        public var supportedParameters: [String: OpenRouter.ParameterDescriptor]
        public let type: OpenRouter.ModelOutputModalityV2.Video.TypeValue
        public var passthroughParameters: [String: OpenRouter.ParameterDescriptor]?
        public var streaming: Bool?

        public init(supportedParameters: [String: OpenRouter.ParameterDescriptor], passthroughParameters: [String: OpenRouter.ParameterDescriptor]? = nil, streaming: Bool? = nil) {
            self.supportedParameters = supportedParameters
            self.passthroughParameters = passthroughParameters
            self.streaming = streaming
            self.type = .video
        }

        private init(
            supportedParameters: [String: OpenRouter.ParameterDescriptor],
            type: OpenRouter.ModelOutputModalityV2.Video.TypeValue,
            passthroughParameters: [String: OpenRouter.ParameterDescriptor]?,
            streaming: Bool?
        ) {
            self.supportedParameters = supportedParameters
            self.type = type
            self.passthroughParameters = passthroughParameters
            self.streaming = streaming
        }
    }
}

extension OpenRouter.ModelOutputModalityV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Speech: Hashable, Sendable, JSON.Coded {
        public var supportedParameters: [String: OpenRouter.ParameterDescriptor]
        public let type: OpenRouter.ModelOutputModalityV2.Speech.TypeValue
        public var passthroughParameters: [String: OpenRouter.ParameterDescriptor]?
        public var streaming: Bool?

        public init(supportedParameters: [String: OpenRouter.ParameterDescriptor], passthroughParameters: [String: OpenRouter.ParameterDescriptor]? = nil, streaming: Bool? = nil) {
            self.supportedParameters = supportedParameters
            self.passthroughParameters = passthroughParameters
            self.streaming = streaming
            self.type = .speech
        }

        private init(
            supportedParameters: [String: OpenRouter.ParameterDescriptor],
            type: OpenRouter.ModelOutputModalityV2.Speech.TypeValue,
            passthroughParameters: [String: OpenRouter.ParameterDescriptor]?,
            streaming: Bool?
        ) {
            self.supportedParameters = supportedParameters
            self.type = type
            self.passthroughParameters = passthroughParameters
            self.streaming = streaming
        }
    }
}

extension OpenRouter.ModelOutputModalityV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transcription: Hashable, Sendable, JSON.Coded {
        public var supportedParameters: [String: OpenRouter.ParameterDescriptor]
        public let type: OpenRouter.ModelOutputModalityV2.Transcription.TypeValue
        public var passthroughParameters: [String: OpenRouter.ParameterDescriptor]?
        public var streaming: Bool?

        public init(supportedParameters: [String: OpenRouter.ParameterDescriptor], passthroughParameters: [String: OpenRouter.ParameterDescriptor]? = nil, streaming: Bool? = nil) {
            self.supportedParameters = supportedParameters
            self.passthroughParameters = passthroughParameters
            self.streaming = streaming
            self.type = .transcription
        }

        private init(
            supportedParameters: [String: OpenRouter.ParameterDescriptor],
            type: OpenRouter.ModelOutputModalityV2.Transcription.TypeValue,
            passthroughParameters: [String: OpenRouter.ParameterDescriptor]?,
            streaming: Bool?
        ) {
            self.supportedParameters = supportedParameters
            self.type = type
            self.passthroughParameters = passthroughParameters
            self.streaming = streaming
        }
    }
}

extension OpenRouter.ModelOutputModalityV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embeddings: Hashable, Sendable, JSON.Coded {
        public var supportedParameters: [String: OpenRouter.ParameterDescriptor]
        public let type: OpenRouter.ModelOutputModalityV2.Embeddings.TypeValue
        public var passthroughParameters: [String: OpenRouter.ParameterDescriptor]?

        public init(supportedParameters: [String: OpenRouter.ParameterDescriptor], passthroughParameters: [String: OpenRouter.ParameterDescriptor]? = nil) {
            self.supportedParameters = supportedParameters
            self.passthroughParameters = passthroughParameters
            self.type = .embeddings
        }

        private init(
            supportedParameters: [String: OpenRouter.ParameterDescriptor],
            type: OpenRouter.ModelOutputModalityV2.Embeddings.TypeValue,
            passthroughParameters: [String: OpenRouter.ParameterDescriptor]?
        ) {
            self.supportedParameters = supportedParameters
            self.type = type
            self.passthroughParameters = passthroughParameters
        }
    }
}

extension OpenRouter.ModelOutputModalityV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rerank: Hashable, Sendable, JSON.Coded {
        public var supportedParameters: [String: OpenRouter.ParameterDescriptor]
        public let type: OpenRouter.ModelOutputModalityV2.Rerank.TypeValue
        public var passthroughParameters: [String: OpenRouter.ParameterDescriptor]?

        public init(supportedParameters: [String: OpenRouter.ParameterDescriptor], passthroughParameters: [String: OpenRouter.ParameterDescriptor]? = nil) {
            self.supportedParameters = supportedParameters
            self.passthroughParameters = passthroughParameters
            self.type = .rerank
        }

        private init(
            supportedParameters: [String: OpenRouter.ParameterDescriptor],
            type: OpenRouter.ModelOutputModalityV2.Rerank.TypeValue,
            passthroughParameters: [String: OpenRouter.ParameterDescriptor]?
        ) {
            self.supportedParameters = supportedParameters
            self.type = type
            self.passthroughParameters = passthroughParameters
        }
    }
}

extension OpenRouter.ModelOutputModalityV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Decisions: Hashable, Sendable, JSON.Coded {
        public var supportedParameters: [String: OpenRouter.ParameterDescriptor]
        public let type: OpenRouter.ModelOutputModalityV2.Decisions.TypeValue
        public var maxChoiceOptions: Int64?
        public var maxScoreLevels: Int64?
        public var passthroughParameters: [String: OpenRouter.ParameterDescriptor]?

        public init(
            supportedParameters: [String: OpenRouter.ParameterDescriptor],
            maxChoiceOptions: Int64? = nil,
            maxScoreLevels: Int64? = nil,
            passthroughParameters: [String: OpenRouter.ParameterDescriptor]? = nil
        ) {
            self.supportedParameters = supportedParameters
            self.maxChoiceOptions = maxChoiceOptions
            self.maxScoreLevels = maxScoreLevels
            self.passthroughParameters = passthroughParameters
            self.type = .decisions
        }

        private init(
            supportedParameters: [String: OpenRouter.ParameterDescriptor],
            type: OpenRouter.ModelOutputModalityV2.Decisions.TypeValue,
            maxChoiceOptions: Int64?,
            maxScoreLevels: Int64?,
            passthroughParameters: [String: OpenRouter.ParameterDescriptor]?
        ) {
            self.supportedParameters = supportedParameters
            self.type = type
            self.maxChoiceOptions = maxChoiceOptions
            self.maxScoreLevels = maxScoreLevels
            self.passthroughParameters = passthroughParameters
        }
    }
}

extension OpenRouter.ModelOutputModalityV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audio: Hashable, Sendable, JSON.Coded {
        public var supportedParameters: [String: OpenRouter.ParameterDescriptor]
        public let type: OpenRouter.ModelOutputModalityV2.Audio.TypeValue
        public var passthroughParameters: [String: OpenRouter.ParameterDescriptor]?
        public var streaming: Bool?

        public init(supportedParameters: [String: OpenRouter.ParameterDescriptor], passthroughParameters: [String: OpenRouter.ParameterDescriptor]? = nil, streaming: Bool? = nil) {
            self.supportedParameters = supportedParameters
            self.passthroughParameters = passthroughParameters
            self.streaming = streaming
            self.type = .audio
        }

        private init(
            supportedParameters: [String: OpenRouter.ParameterDescriptor],
            type: OpenRouter.ModelOutputModalityV2.Audio.TypeValue,
            passthroughParameters: [String: OpenRouter.ParameterDescriptor]?,
            streaming: Bool?
        ) {
            self.supportedParameters = supportedParameters
            self.type = type
            self.passthroughParameters = passthroughParameters
            self.streaming = streaming
        }
    }
}

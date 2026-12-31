public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum SpeechInputModality: Hashable, Sendable, JSON.Coded {
        indirect case text(OpenRouter.SpeechInputModality.Text)
        indirect case audio(OpenRouter.SpeechInputModality.Audio)
        indirect case image(OpenRouter.SpeechInputModality.Image)
        indirect case video(OpenRouter.SpeechInputModality.Video)
        case other(JSON)
    }
}

extension OpenRouter.SpeechInputModality.Text.Turns {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "required": .required
            case "optional": .optional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .required: "required"
        case .optional: "optional"
        case .other(let value): value
        }
    }
}

extension OpenRouter.SpeechInputModality.Text.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.SpeechInputModality.Text {
    public enum Turns: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case required
        case optional
        case other(String)
    }
}

extension OpenRouter.SpeechInputModality.Text {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension OpenRouter.SpeechInputModality.Audio.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.SpeechInputModality.Audio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupportedInputs: Hashable, Sendable, JSON.Coded {
        public var references: OpenRouter.SpeechReferenceCount

        public init(references: OpenRouter.SpeechReferenceCount) {
            self.references = references
        }
    }
}

extension OpenRouter.SpeechInputModality.Audio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audio
    }
}

extension OpenRouter.SpeechInputModality.Image.SupportedInputs.Audio {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "required": .required
            case "excluded": .excluded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .required: "required"
        case .excluded: "excluded"
        case .other(let value): value
        }
    }
}

extension OpenRouter.SpeechInputModality.Image.SupportedInputs {
    public enum Audio: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case required
        case excluded
        case other(String)
    }
}

extension OpenRouter.SpeechInputModality.Image.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.SpeechInputModality.Image {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupportedInputs: Hashable, Sendable, JSON.Coded {
        public var references: OpenRouter.SpeechReferenceCount
        public var audio: OpenRouter.SpeechInputModality.Image.SupportedInputs.Audio?

        public init(references: OpenRouter.SpeechReferenceCount, audio: OpenRouter.SpeechInputModality.Image.SupportedInputs.Audio? = nil) {
            self.references = references
            self.audio = audio
        }
    }
}

extension OpenRouter.SpeechInputModality.Image {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case image
    }
}

extension OpenRouter.SpeechInputModality.Video.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.SpeechInputModality.Video {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupportedInputs: Hashable, Sendable, JSON.Coded {
        public var references: OpenRouter.SpeechReferenceCount

        public init(references: OpenRouter.SpeechReferenceCount) {
            self.references = references
        }
    }
}

extension OpenRouter.SpeechInputModality.Video {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case video
    }
}

extension OpenRouter.SpeechInputModality {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("audio") { return .audio(try OpenRouter.SpeechInputModality.Audio.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image") { return .image(try OpenRouter.SpeechInputModality.Image.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("video") { return .video(try OpenRouter.SpeechInputModality.Video.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .text(try OpenRouter.SpeechInputModality.Text.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try OpenRouter.SpeechInputModality.Text.coder.json(value)
                case .audio(let value): try OpenRouter.SpeechInputModality.Audio.coder.json(value)
                case .image(let value): try OpenRouter.SpeechInputModality.Image.coder.json(value)
                case .video(let value): try OpenRouter.SpeechInputModality.Video.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.SpeechInputModality {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.SpeechInputModality.Text.TypeValue
        public var maxCharacters: Int64?
        public var turns: OpenRouter.SpeechInputModality.Text.Turns?

        public init(maxCharacters: Int64? = nil, turns: OpenRouter.SpeechInputModality.Text.Turns? = nil) {
            self.maxCharacters = maxCharacters
            self.turns = turns
            self.type = .text
        }

        private init(type: OpenRouter.SpeechInputModality.Text.TypeValue, maxCharacters: Int64?, turns: OpenRouter.SpeechInputModality.Text.Turns?) {
            self.type = type
            self.maxCharacters = maxCharacters
            self.turns = turns
        }
    }
}

extension OpenRouter.SpeechInputModality {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audio: Hashable, Sendable, JSON.Coded {
        public var supportedInputs: OpenRouter.SpeechInputModality.Audio.SupportedInputs
        public let type: OpenRouter.SpeechInputModality.Audio.TypeValue

        public init(supportedInputs: OpenRouter.SpeechInputModality.Audio.SupportedInputs) {
            self.supportedInputs = supportedInputs
            self.type = .audio
        }

        private init(supportedInputs: OpenRouter.SpeechInputModality.Audio.SupportedInputs, type: OpenRouter.SpeechInputModality.Audio.TypeValue) {
            self.supportedInputs = supportedInputs
            self.type = type
        }
    }
}

extension OpenRouter.SpeechInputModality {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Image: Hashable, Sendable, JSON.Coded {
        public var supportedInputs: OpenRouter.SpeechInputModality.Image.SupportedInputs
        public let type: OpenRouter.SpeechInputModality.Image.TypeValue

        public init(supportedInputs: OpenRouter.SpeechInputModality.Image.SupportedInputs) {
            self.supportedInputs = supportedInputs
            self.type = .image
        }

        private init(supportedInputs: OpenRouter.SpeechInputModality.Image.SupportedInputs, type: OpenRouter.SpeechInputModality.Image.TypeValue) {
            self.supportedInputs = supportedInputs
            self.type = type
        }
    }
}

extension OpenRouter.SpeechInputModality {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Video: Hashable, Sendable, JSON.Coded {
        public var supportedInputs: OpenRouter.SpeechInputModality.Video.SupportedInputs
        public let type: OpenRouter.SpeechInputModality.Video.TypeValue

        public init(supportedInputs: OpenRouter.SpeechInputModality.Video.SupportedInputs) {
            self.supportedInputs = supportedInputs
            self.type = .video
        }

        private init(supportedInputs: OpenRouter.SpeechInputModality.Video.SupportedInputs, type: OpenRouter.SpeechInputModality.Video.TypeValue) {
            self.supportedInputs = supportedInputs
            self.type = type
        }
    }
}

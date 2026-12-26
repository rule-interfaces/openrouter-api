public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageModelArchitecture: Hashable, Sendable, JSON.Coded {
        public var inputModalities: [OpenRouter.ImageModelArchitecture.InputModalities]
        public var outputModalities: [OpenRouter.ImageModelArchitecture.OutputModalities]

        public init(inputModalities: [OpenRouter.ImageModelArchitecture.InputModalities], outputModalities: [OpenRouter.ImageModelArchitecture.OutputModalities]) {
            self.inputModalities = inputModalities
            self.outputModalities = outputModalities
        }
    }
}

extension OpenRouter.ImageModelArchitecture.InputModalities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            case "file": .file
            case "audio": .audio
            case "video": .video
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .file: "file"
        case .audio: "audio"
        case .video: "video"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ImageModelArchitecture.OutputModalities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            case "embeddings": .embeddings
            case "audio": .audio
            case "video": .video
            case "rerank": .rerank
            case "decisions": .decisions
            case "speech": .speech
            case "transcription": .transcription
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .embeddings: "embeddings"
        case .audio: "audio"
        case .video: "video"
        case .rerank: "rerank"
        case .decisions: "decisions"
        case .speech: "speech"
        case .transcription: "transcription"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ImageModelArchitecture {
    public enum InputModalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case file
        case audio
        case video
        case other(String)
    }
}

extension OpenRouter.ImageModelArchitecture {
    public enum OutputModalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case embeddings
        case audio
        case video
        case rerank
        case decisions
        case speech
        case transcription
        case other(String)
    }
}

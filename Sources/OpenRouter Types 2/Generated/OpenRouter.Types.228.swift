public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponsesInputAudioFormat: Hashable, Sendable, JSON.Coded {
        public var type: OpenRouter.ResponsesInputAudioFormat.TypeValue
        public var sampleRate: Int64?

        public init(type: OpenRouter.ResponsesInputAudioFormat.TypeValue, sampleRate: Int64? = nil) {
            self.type = type
            self.sampleRate = sampleRate
        }
    }
}

extension OpenRouter.ResponsesInputAudioFormat.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "audio/wav": .audioWav
            case "audio/mpeg": .audioMpeg
            case "audio/mp4": .audioMp4
            case "audio/webm": .audioWebm
            case "audio/ogg": .audioOgg
            case "audio/pcm": .audioPcm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audioWav: "audio/wav"
        case .audioMpeg: "audio/mpeg"
        case .audioMp4: "audio/mp4"
        case .audioWebm: "audio/webm"
        case .audioOgg: "audio/ogg"
        case .audioPcm: "audio/pcm"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ResponsesInputAudioFormat {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audioWav
        case audioMpeg
        case audioMp4
        case audioWebm
        case audioOgg
        case audioPcm
        case other(String)
    }
}

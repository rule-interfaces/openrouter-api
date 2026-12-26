public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechSupportedParameters: Hashable, Sendable, JSON.Coded {
        public var instructions: OpenRouter.SpeechUnknownParameter?
        public var responseFormat: OpenRouter.SpeechEnumParameter?
        public var separateTracks: OpenRouter.SpeechSupportedParameters.SeparateTracks?
        public var speed: OpenRouter.SpeechRangeParameter?
        public var streamFormat: OpenRouter.SpeechSupportedParameters.StreamFormat?
        public var timestampGranularities: OpenRouter.SpeechSupportedParameters.TimestampGranularities?
        public var voice: OpenRouter.SpeechVoiceParameter?

        public init(
            instructions: OpenRouter.SpeechUnknownParameter? = nil,
            responseFormat: OpenRouter.SpeechEnumParameter? = nil,
            separateTracks: OpenRouter.SpeechSupportedParameters.SeparateTracks? = nil,
            speed: OpenRouter.SpeechRangeParameter? = nil,
            streamFormat: OpenRouter.SpeechSupportedParameters.StreamFormat? = nil,
            timestampGranularities: OpenRouter.SpeechSupportedParameters.TimestampGranularities? = nil,
            voice: OpenRouter.SpeechVoiceParameter? = nil
        ) {
            self.instructions = instructions
            self.responseFormat = responseFormat
            self.separateTracks = separateTracks
            self.speed = speed
            self.streamFormat = streamFormat
            self.timestampGranularities = timestampGranularities
            self.voice = voice
        }
    }
}

extension OpenRouter.SpeechSupportedParameters.SeparateTracks.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.SpeechSupportedParameters.SeparateTracks {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unknown
    }
}

extension OpenRouter.SpeechSupportedParameters.StreamFormat.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.SpeechSupportedParameters.StreamFormat {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `enum`
    }
}

extension OpenRouter.SpeechSupportedParameters.TimestampGranularities.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.SpeechSupportedParameters.TimestampGranularities {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `enum`
    }
}

extension OpenRouter.SpeechSupportedParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeparateTracks: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.SpeechSupportedParameters.SeparateTracks.TypeValue

        public init() {
            self.type = .unknown
        }

        private init(type: OpenRouter.SpeechSupportedParameters.SeparateTracks.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.SpeechSupportedParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamFormat: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.SpeechSupportedParameters.StreamFormat.TypeValue
        public var values: [String]

        public init(values: [String]) {
            self.values = values
            self.type = .`enum`
        }

        private init(type: OpenRouter.SpeechSupportedParameters.StreamFormat.TypeValue, values: [String]) {
            self.type = type
            self.values = values
        }
    }
}

extension OpenRouter.SpeechSupportedParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimestampGranularities: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.SpeechSupportedParameters.TimestampGranularities.TypeValue
        public var values: [String]

        public init(values: [String]) {
            self.values = values
            self.type = .`enum`
        }

        private init(type: OpenRouter.SpeechSupportedParameters.TimestampGranularities.TypeValue, values: [String]) {
            self.type = type
            self.values = values
        }
    }
}

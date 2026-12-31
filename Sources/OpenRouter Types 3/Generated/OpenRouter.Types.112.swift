public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechSupportedParameters: Hashable, Sendable, JSON.Coded {
        public var instructions: OpenRouter.SpeechUnknownParameter?
        public var responseFormat: OpenRouter.SpeechEnumParameter?
        public var separateTracks: OpenRouter.SpeechUnknownParameter?
        public var speed: OpenRouter.SpeechRangeParameter?
        public var streamFormat: OpenRouter.SpeechEnumParameter?
        public var timestampGranularities: OpenRouter.SpeechEnumParameter?
        public var voice: OpenRouter.SpeechVoiceParameter?

        public init(
            instructions: OpenRouter.SpeechUnknownParameter? = nil,
            responseFormat: OpenRouter.SpeechEnumParameter? = nil,
            separateTracks: OpenRouter.SpeechUnknownParameter? = nil,
            speed: OpenRouter.SpeechRangeParameter? = nil,
            streamFormat: OpenRouter.SpeechEnumParameter? = nil,
            timestampGranularities: OpenRouter.SpeechEnumParameter? = nil,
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

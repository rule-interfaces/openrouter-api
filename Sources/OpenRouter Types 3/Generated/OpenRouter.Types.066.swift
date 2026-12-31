public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechInputReferenceAudio: Hashable, Sendable, JSON.Coded {
        public var inputAudio: OpenRouter.SpeechInputReferenceAudioInput
        public let type: OpenRouter.SpeechInputReferenceAudio.TypeValue

        public init(inputAudio: OpenRouter.SpeechInputReferenceAudioInput) {
            self.inputAudio = inputAudio
            self.type = .inputAudio
        }

        private init(inputAudio: OpenRouter.SpeechInputReferenceAudioInput, type: OpenRouter.SpeechInputReferenceAudio.TypeValue) {
            self.inputAudio = inputAudio
            self.type = type
        }
    }
}

extension OpenRouter.SpeechInputReferenceAudio.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.SpeechInputReferenceAudio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
    }
}

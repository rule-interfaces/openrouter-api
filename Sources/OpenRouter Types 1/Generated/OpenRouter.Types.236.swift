public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatContentAudio: Hashable, Sendable, JSON.Coded {
        public var inputAudio: OpenRouter.ChatContentAudio.InputAudio
        public let type: OpenRouter.ChatContentAudio.TypeValue

        public init(inputAudio: OpenRouter.ChatContentAudio.InputAudio) {
            self.inputAudio = inputAudio
            self.type = .inputAudio
        }

        private init(inputAudio: OpenRouter.ChatContentAudio.InputAudio, type: OpenRouter.ChatContentAudio.TypeValue) {
            self.inputAudio = inputAudio
            self.type = type
        }
    }
}

extension OpenRouter.ChatContentAudio.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ChatContentAudio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudio: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var format: String

        public init(data: String, format: String) {
            self.data = data
            self.format = format
        }
    }
}

extension OpenRouter.ChatContentAudio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
    }
}

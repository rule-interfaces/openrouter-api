public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentPartInputAudio: Hashable, Sendable, JSON.Coded {
        public var inputAudio: OpenRouter.MultimodalMedia
        public let type: OpenRouter.ContentPartInputAudio.TypeValue

        public init(inputAudio: OpenRouter.MultimodalMedia) {
            self.inputAudio = inputAudio
            self.type = .inputAudio
        }

        private init(inputAudio: OpenRouter.MultimodalMedia, type: OpenRouter.ContentPartInputAudio.TypeValue) {
            self.inputAudio = inputAudio
            self.type = type
        }
    }
}

extension OpenRouter.ContentPartInputAudio.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ContentPartInputAudio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
    }
}

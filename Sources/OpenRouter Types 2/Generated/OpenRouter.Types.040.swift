public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechInputReferenceText: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: OpenRouter.SpeechInputReferenceText.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(text: String, type: OpenRouter.SpeechInputReferenceText.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension OpenRouter.SpeechInputReferenceText.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.SpeechInputReferenceText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

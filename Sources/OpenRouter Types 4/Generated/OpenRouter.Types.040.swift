public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechOutputModality: Hashable, Sendable, JSON.Coded {
        public var supportedParameters: OpenRouter.SpeechSupportedParameters
        public let type: OpenRouter.SpeechOutputModality.TypeValue
        public var languages: [String]?

        public init(supportedParameters: OpenRouter.SpeechSupportedParameters, languages: [String]? = nil) {
            self.supportedParameters = supportedParameters
            self.languages = languages
            self.type = .speech
        }

        private init(supportedParameters: OpenRouter.SpeechSupportedParameters, type: OpenRouter.SpeechOutputModality.TypeValue, languages: [String]?) {
            self.supportedParameters = supportedParameters
            self.type = type
            self.languages = languages
        }
    }
}

extension OpenRouter.SpeechOutputModality.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.SpeechOutputModality {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case speech
    }
}

public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechModelEndpoint: Hashable, Sendable, JSON.Coded {
        public var inputModalities: [OpenRouter.SpeechInputModality]
        public var outputModalities: [OpenRouter.SpeechOutputModality]
        public var providerName: String
        public var providerSlug: String

        public init(inputModalities: [OpenRouter.SpeechInputModality], outputModalities: [OpenRouter.SpeechOutputModality], providerName: String, providerSlug: String) {
            self.inputModalities = inputModalities
            self.outputModalities = outputModalities
            self.providerName = providerName
            self.providerSlug = providerSlug
        }
    }
}

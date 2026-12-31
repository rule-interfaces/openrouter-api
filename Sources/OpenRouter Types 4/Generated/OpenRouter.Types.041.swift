public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptionModelEndpoint: Hashable, Sendable, JSON.Coded {
        public var inputModalities: [OpenRouter.ModelInputModalityV2]
        public var outputModalities: [OpenRouter.ModelOutputModalityV2]
        public var providerName: String
        public var providerSlug: String

        public init(inputModalities: [OpenRouter.ModelInputModalityV2], outputModalities: [OpenRouter.ModelOutputModalityV2], providerName: String, providerSlug: String) {
            self.inputModalities = inputModalities
            self.outputModalities = outputModalities
            self.providerName = providerName
            self.providerSlug = providerSlug
        }
    }
}

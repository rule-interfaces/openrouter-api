import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicPricing: Hashable, Sendable, JSON.Coded {
        public var completion: String
        public var prompt: String
        public var audio: String?
        public var audioOutput: String?
        public var discount: Double?
        public var image: String?
        public var imageOutput: String?
        public var imageToken: String?
        public var inputAudioCache: String?
        public var inputCacheRead: String?
        public var inputCacheWrite: String?
        @Named("input_cache_write_1h")
        public var inputCacheWrite1H: String?
        public var internalReasoning: String?
        public var overrides: [OpenRouter.PricingOverride]?
        public var request: String?
        public var webSearch: String?

        public init(
            completion: String,
            prompt: String,
            audio: String? = nil,
            audioOutput: String? = nil,
            discount: Double? = nil,
            image: String? = nil,
            imageOutput: String? = nil,
            imageToken: String? = nil,
            inputAudioCache: String? = nil,
            inputCacheRead: String? = nil,
            inputCacheWrite: String? = nil,
            inputCacheWrite1H: String? = nil,
            internalReasoning: String? = nil,
            overrides: [OpenRouter.PricingOverride]? = nil,
            request: String? = nil,
            webSearch: String? = nil
        ) {
            self.completion = completion
            self.prompt = prompt
            self.audio = audio
            self.audioOutput = audioOutput
            self.discount = discount
            self.image = image
            self.imageOutput = imageOutput
            self.imageToken = imageToken
            self.inputAudioCache = inputAudioCache
            self.inputCacheRead = inputCacheRead
            self.inputCacheWrite = inputCacheWrite
            self.inputCacheWrite1H = inputCacheWrite1H
            self.internalReasoning = internalReasoning
            self.overrides = overrides
            self.request = request
            self.webSearch = webSearch
        }
    }
}

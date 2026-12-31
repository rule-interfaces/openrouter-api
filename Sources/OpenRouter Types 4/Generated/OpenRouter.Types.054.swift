public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmbeddingsModel: Hashable, Sendable, JSON.Coded {
        public var architecture: OpenRouter.ModelArchitecture
        public var canonicalSlug: String
        public var created: Int64
        public var endpoints: [String]
        public var id: String
        public var links: OpenRouter.ModelLinks
        public var name: String
        public var pricing: OpenRouter.PublicPricing
        public var supportedParameters: [OpenRouter.EmbeddingsModel.SupportedParameters]
        public var topProvider: OpenRouter.TopProviderInfo
        public var aliasTarget: OpenRouter.ModelAliasTarget?
        public var benchmarks: OpenRouter.ModelBenchmarks?
        public var contextLength: Int64?
        public var defaultParameters: OpenRouter.DefaultParameters?
        public var description: String?
        public var expirationDate: String?
        public var huggingFaceId: String?
        public var isOpenWeight: Bool?
        public var knowledgeCutoff: String?
        public var perRequestLimits: OpenRouter.PerRequestLimits?
        public var reasoning: OpenRouter.ModelReasoning?
        public var supportedVoices: [String]?
        public var inputModalities: [OpenRouter.ModelInputModalityV2]?
        public var outputModalities: [OpenRouter.ModelOutputModalityV2]?

        @inline(never)
        public init(
            architecture: OpenRouter.ModelArchitecture,
            canonicalSlug: String,
            created: Int64,
            endpoints: [String],
            id: String,
            links: OpenRouter.ModelLinks,
            name: String,
            pricing: OpenRouter.PublicPricing,
            supportedParameters: [OpenRouter.EmbeddingsModel.SupportedParameters],
            topProvider: OpenRouter.TopProviderInfo,
            aliasTarget: OpenRouter.ModelAliasTarget? = nil,
            benchmarks: OpenRouter.ModelBenchmarks? = nil,
            contextLength: Int64? = nil,
            defaultParameters: OpenRouter.DefaultParameters? = nil,
            description: String? = nil,
            expirationDate: String? = nil,
            huggingFaceId: String? = nil,
            isOpenWeight: Bool? = nil,
            knowledgeCutoff: String? = nil,
            perRequestLimits: OpenRouter.PerRequestLimits? = nil,
            reasoning: OpenRouter.ModelReasoning? = nil,
            supportedVoices: [String]? = nil,
            inputModalities: [OpenRouter.ModelInputModalityV2]? = nil,
            outputModalities: [OpenRouter.ModelOutputModalityV2]? = nil
        ) {
            self.architecture = architecture
            self.canonicalSlug = canonicalSlug
            self.created = created
            self.endpoints = endpoints
            self.id = id
            self.links = links
            self.name = name
            self.pricing = pricing
            self.supportedParameters = supportedParameters
            self.topProvider = topProvider
            self.aliasTarget = aliasTarget
            self.benchmarks = benchmarks
            self.contextLength = contextLength
            self.defaultParameters = defaultParameters
            self.description = description
            self.expirationDate = expirationDate
            self.huggingFaceId = huggingFaceId
            self.isOpenWeight = isOpenWeight
            self.knowledgeCutoff = knowledgeCutoff
            self.perRequestLimits = perRequestLimits
            self.reasoning = reasoning
            self.supportedVoices = supportedVoices
            self.inputModalities = inputModalities
            self.outputModalities = outputModalities
        }
    }
}

extension OpenRouter.EmbeddingsModel.SupportedParameters {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "temperature": .temperature
            case "top_p": .topP
            case "top_k": .topK
            case "min_p": .minP
            case "top_a": .topA
            case "frequency_penalty": .frequencyPenalty
            case "presence_penalty": .presencePenalty
            case "repetition_penalty": .repetitionPenalty
            case "max_tokens": .maxTokens
            case "max_completion_tokens": .maxCompletionTokens
            case "logit_bias": .logitBias
            case "logprobs": .logprobs
            case "top_logprobs": .topLogprobs
            case "prediction": .prediction
            case "seed": .seed
            case "response_format": .responseFormat
            case "structured_outputs": .structuredOutputs
            case "strict_tool_schemas": .strictToolSchemas
            case "stop": .stop
            case "tools": .tools
            case "tool_choice": .toolChoice
            case "parallel_tool_calls": .parallelToolCalls
            case "include_reasoning": .includeReasoning
            case "reasoning": .reasoning
            case "reasoning_effort": .reasoningEffort
            case "web_search_options": .webSearchOptions
            case "verbosity": .verbosity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .temperature: "temperature"
        case .topP: "top_p"
        case .topK: "top_k"
        case .minP: "min_p"
        case .topA: "top_a"
        case .frequencyPenalty: "frequency_penalty"
        case .presencePenalty: "presence_penalty"
        case .repetitionPenalty: "repetition_penalty"
        case .maxTokens: "max_tokens"
        case .maxCompletionTokens: "max_completion_tokens"
        case .logitBias: "logit_bias"
        case .logprobs: "logprobs"
        case .topLogprobs: "top_logprobs"
        case .prediction: "prediction"
        case .seed: "seed"
        case .responseFormat: "response_format"
        case .structuredOutputs: "structured_outputs"
        case .strictToolSchemas: "strict_tool_schemas"
        case .stop: "stop"
        case .tools: "tools"
        case .toolChoice: "tool_choice"
        case .parallelToolCalls: "parallel_tool_calls"
        case .includeReasoning: "include_reasoning"
        case .reasoning: "reasoning"
        case .reasoningEffort: "reasoning_effort"
        case .webSearchOptions: "web_search_options"
        case .verbosity: "verbosity"
        case .other(let value): value
        }
    }
}

extension OpenRouter.EmbeddingsModel {
    public enum SupportedParameters: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case temperature
        case topP
        case topK
        case minP
        case topA
        case frequencyPenalty
        case presencePenalty
        case repetitionPenalty
        case maxTokens
        case maxCompletionTokens
        case logitBias
        case logprobs
        case topLogprobs
        case prediction
        case seed
        case responseFormat
        case structuredOutputs
        case strictToolSchemas
        case stop
        case tools
        case toolChoice
        case parallelToolCalls
        case includeReasoning
        case reasoning
        case reasoningEffort
        case webSearchOptions
        case verbosity
        case other(String)
    }
}

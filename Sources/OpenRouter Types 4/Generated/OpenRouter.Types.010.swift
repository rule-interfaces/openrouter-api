import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicZdrEndpoint: Hashable, Sendable, JSON.Coded {
        public var contextLength: Int64
        public var modelId: String
        public var modelName: String
        public var name: String
        public var nativeTools: [String: OpenRouter.NativeTools]
        public var pricing: OpenRouter.Pricing
        public var providerName: OpenRouter.PublicZdrEndpoint.ProviderName
        public var supportedParameters: [OpenRouter.PublicZdrEndpoint.SupportedParameters]
        public var supportsDiarization: Bool
        public var supportsImplicitCaching: Bool
        public var supportsToolChoice: OpenRouter.ToolChoiceSupport
        public var tag: String
        @Named("throughput_last_30m")
        public var throughputLast30M: OpenRouter.PublicZdrEndpoint.ThroughputLast30M
        public var safetyRetention: Bool
        @Named("latency_last_30m")
        public var latencyLast30M: OpenRouter.PercentileStats?
        public var maxCompletionTokens: Int64?
        public var maxPromptTokens: Int64?
        @Named("perf_last_30m_by_workload")
        public var perfLast30MByWorkload: OpenRouter.PerfLast30mByWorkload?
        public var quantization: OpenRouter.PublicZdrEndpoint.Quantization?
        public var serviceTier: OpenRouter.PublicZdrEndpoint.ServiceTier?
        public var status: Int64?
        public var supportsImageReference: Bool?
        public var supportsMultipleAudioReferences: Bool?
        public var supportsVoiceCloning: Bool?
        @Named("uptime_last_1d")
        public var uptimeLast1D: Double?
        @Named("uptime_last_30m")
        public var uptimeLast30M: Double?
        @Named("uptime_last_5m")
        public var uptimeLast5M: Double?

        public init(
            contextLength: Int64,
            modelId: String,
            modelName: String,
            name: String,
            nativeTools: [String: OpenRouter.NativeTools],
            pricing: OpenRouter.Pricing,
            providerName: OpenRouter.PublicZdrEndpoint.ProviderName,
            supportedParameters: [OpenRouter.PublicZdrEndpoint.SupportedParameters],
            supportsDiarization: Bool,
            supportsImplicitCaching: Bool,
            supportsToolChoice: OpenRouter.ToolChoiceSupport,
            tag: String,
            throughputLast30M: OpenRouter.PublicZdrEndpoint.ThroughputLast30M,
            safetyRetention: Bool,
            latencyLast30M: OpenRouter.PercentileStats? = nil,
            maxCompletionTokens: Int64? = nil,
            maxPromptTokens: Int64? = nil,
            perfLast30MByWorkload: OpenRouter.PerfLast30mByWorkload? = nil,
            quantization: OpenRouter.PublicZdrEndpoint.Quantization? = nil,
            serviceTier: OpenRouter.PublicZdrEndpoint.ServiceTier? = nil,
            status: Int64? = nil,
            supportsImageReference: Bool? = nil,
            supportsMultipleAudioReferences: Bool? = nil,
            supportsVoiceCloning: Bool? = nil,
            uptimeLast1D: Double? = nil,
            uptimeLast30M: Double? = nil,
            uptimeLast5M: Double? = nil
        ) {
            self.contextLength = contextLength
            self.modelId = modelId
            self.modelName = modelName
            self.name = name
            self.nativeTools = nativeTools
            self.pricing = pricing
            self.providerName = providerName
            self.supportedParameters = supportedParameters
            self.supportsDiarization = supportsDiarization
            self.supportsImplicitCaching = supportsImplicitCaching
            self.supportsToolChoice = supportsToolChoice
            self.tag = tag
            self.throughputLast30M = throughputLast30M
            self.safetyRetention = safetyRetention
            self.latencyLast30M = latencyLast30M
            self.maxCompletionTokens = maxCompletionTokens
            self.maxPromptTokens = maxPromptTokens
            self.perfLast30MByWorkload = perfLast30MByWorkload
            self.quantization = quantization
            self.serviceTier = serviceTier
            self.status = status
            self.supportsImageReference = supportsImageReference
            self.supportsMultipleAudioReferences = supportsMultipleAudioReferences
            self.supportsVoiceCloning = supportsVoiceCloning
            self.uptimeLast1D = uptimeLast1D
            self.uptimeLast30M = uptimeLast30M
            self.uptimeLast5M = uptimeLast5M
        }
    }
}

extension OpenRouter.PublicZdrEndpoint.ProviderName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Hyperbolic": .hyperbolic
            case "Modal": .modal
            case "AkashML": .akashMl
            case "AI21": .ai21
            case "AionLabs": .aionLabs
            case "Alchemy": .alchemy
            case "Alibaba": .alibaba
            case "Ambient": .ambient
            case "Ant Digital": .antDigital
            case "Baidu": .baidu
            case "Amazon Bedrock": .amazonBedrock
            case "Amazon Nova": .amazonNova
            case "Anthropic": .anthropic
            case "Anyscale": .anyscale
            case "Arcee AI": .arceeAi
            case "AssemblyAI": .assemblyAi
            case "AtlasCloud": .atlasCloud
            case "Avian": .avian
            case "Azure": .azure
            case "BaseTen": .baseTen
            case "BytePlus": .bytePlus
            case "Black Forest Labs": .blackForestLabs
            case "Celeris": .celeris
            case "Cerebras": .cerebras
            case "Chutes": .chutes
            case "Cirrascale": .cirrascale
            case "Claude Platform on AWS": .claudePlatformOnAws
            case "Clarifai": .clarifai
            case "Cloudflare": .cloudflare
            case "Cohere": .cohere
            case "Confidential AI": .confidentialAi
            case "CoreWeave": .coreWeave
            case "Cosine": .cosine
            case "Crucible": .crucible
            case "Crusoe": .crusoe
            case "Darkbloom": .darkbloom
            case "Databricks": .databricks
            case "Decart": .decart
            case "Deepgram": .deepgram
            case "DeepInfra": .deepInfra
            case "DeepSeek": .deepSeek
            case "DekaLLM": .dekaLlm
            case "DigitalOcean": .digitalOcean
            case "Doubleword": .doubleword
            case "ElevenLabs": .elevenLabs
            case "Fal": .fal
            case "Featherless": .featherless
            case "Fireworks": .fireworks
            case "Fish Audio": .fishAudio
            case "Friendli": .friendli
            case "GMICloud": .gmiCloud
            case "Google": .google
            case "Google AI Studio": .googleAiStudio
            case "Groq": .groq
            case "HeyGen": .heyGen
            case "Inception": .inception
            case "Inceptron": .inceptron
            case "InferenceNet": .inferenceNet
            case "Ionstream": .ionstream
            case "Infermatic": .infermatic
            case "Io Net": .ioNet
            case "Inferact vLLM": .inferactVLlm
            case "Inflection": .inflection
            case "Inworld": .inworld
            case "Juice": .juice
            case "KT": .kt
            case "LangChain": .langChain
            case "Liquid": .liquid
            case "Makora": .makora
            case "Mara": .mara
            case "Mancer 2": .mancer2
            case "Meta": .meta
            case "Minimax": .minimax
            case "ModelRun": .modelRun
            case "Mistral": .mistral
            case "Modular": .modular
            case "Moonshot AI": .moonshotAi
            case "Morph": .morph
            case "VoyageAI by MongoDB": .voyageAiByMongoDb
            case "TypeSafe": .typeSafe
            case "Near AI": .nearAi
            case "Nebius": .nebius
            case "Nex AGI": .nexAgi
            case "NextBit": .nextBit
            case "Nscale": .nscale
            case "Novita": .novita
            case "Nvidia": .nvidia
            case "Ollama": .ollama
            case "OpenAI": .openAi
            case "OpenInference": .openInference
            case "Ornn": .ornn
            case "Parallel": .parallel
            case "Parasail": .parasail
            case "ParetoAlpha": .paretoAlpha
            case "Pareto Inference": .paretoInference
            case "Particle AI": .particleAi
            case "Pearl Research": .pearlResearch
            case "Poolside": .poolside
            case "PrimaLabs": .primaLabs
            case "PrimeIntellect": .primeIntellect
            case "Perceptron": .perceptron
            case "Perplexity": .perplexity
            case "Phala": .phala
            case "Recraft": .recraft
            case "Recursive": .recursive
            case "Reflection": .reflection
            case "Reka": .reka
            case "Relace": .relace
            case "Respan": .respan
            case "River": .river
            case "Sail Research": .sailResearch
            case "Sakana AI": .sakanaAi
            case "SambaNova": .sambaNova
            case "ScaleDown": .scaleDown
            case "Seed": .seed
            case "SiliconFlow": .siliconFlow
            case "Sourceful": .sourceful
            case "Speechify": .speechify
            case "StepFun": .stepFun
            case "Stealth": .stealth
            case "StreamLake": .streamLake
            case "Subquadratic": .subquadratic
            case "Switchpoint": .switchpoint
            case "Tencent": .tencent
            case "Tenstorrent": .tenstorrent
            case "Thinking Machines": .thinkingMachines
            case "Tinfoil": .tinfoil
            case "Together": .together
            case "Unbiased": .unbiased
            case "Upstage": .upstage
            case "Venice": .venice
            case "Wafer": .wafer
            case "WandB": .wandB
            case "Quiver": .quiver
            case "Krea": .krea
            case "Runway": .runway
            case "Xiaomi": .xiaomi
            case "xAI": .xAi
            case "Z.AI": .zAi
            case "FakeProvider": .fakeProvider
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hyperbolic: "Hyperbolic"
        case .modal: "Modal"
        case .akashMl: "AkashML"
        case .ai21: "AI21"
        case .aionLabs: "AionLabs"
        case .alchemy: "Alchemy"
        case .alibaba: "Alibaba"
        case .ambient: "Ambient"
        case .antDigital: "Ant Digital"
        case .baidu: "Baidu"
        case .amazonBedrock: "Amazon Bedrock"
        case .amazonNova: "Amazon Nova"
        case .anthropic: "Anthropic"
        case .anyscale: "Anyscale"
        case .arceeAi: "Arcee AI"
        case .assemblyAi: "AssemblyAI"
        case .atlasCloud: "AtlasCloud"
        case .avian: "Avian"
        case .azure: "Azure"
        case .baseTen: "BaseTen"
        case .bytePlus: "BytePlus"
        case .blackForestLabs: "Black Forest Labs"
        case .celeris: "Celeris"
        case .cerebras: "Cerebras"
        case .chutes: "Chutes"
        case .cirrascale: "Cirrascale"
        case .claudePlatformOnAws: "Claude Platform on AWS"
        case .clarifai: "Clarifai"
        case .cloudflare: "Cloudflare"
        case .cohere: "Cohere"
        case .confidentialAi: "Confidential AI"
        case .coreWeave: "CoreWeave"
        case .cosine: "Cosine"
        case .crucible: "Crucible"
        case .crusoe: "Crusoe"
        case .darkbloom: "Darkbloom"
        case .databricks: "Databricks"
        case .decart: "Decart"
        case .deepgram: "Deepgram"
        case .deepInfra: "DeepInfra"
        case .deepSeek: "DeepSeek"
        case .dekaLlm: "DekaLLM"
        case .digitalOcean: "DigitalOcean"
        case .doubleword: "Doubleword"
        case .elevenLabs: "ElevenLabs"
        case .fal: "Fal"
        case .featherless: "Featherless"
        case .fireworks: "Fireworks"
        case .fishAudio: "Fish Audio"
        case .friendli: "Friendli"
        case .gmiCloud: "GMICloud"
        case .google: "Google"
        case .googleAiStudio: "Google AI Studio"
        case .groq: "Groq"
        case .heyGen: "HeyGen"
        case .inception: "Inception"
        case .inceptron: "Inceptron"
        case .inferenceNet: "InferenceNet"
        case .ionstream: "Ionstream"
        case .infermatic: "Infermatic"
        case .ioNet: "Io Net"
        case .inferactVLlm: "Inferact vLLM"
        case .inflection: "Inflection"
        case .inworld: "Inworld"
        case .juice: "Juice"
        case .kt: "KT"
        case .langChain: "LangChain"
        case .liquid: "Liquid"
        case .makora: "Makora"
        case .mara: "Mara"
        case .mancer2: "Mancer 2"
        case .meta: "Meta"
        case .minimax: "Minimax"
        case .modelRun: "ModelRun"
        case .mistral: "Mistral"
        case .modular: "Modular"
        case .moonshotAi: "Moonshot AI"
        case .morph: "Morph"
        case .voyageAiByMongoDb: "VoyageAI by MongoDB"
        case .typeSafe: "TypeSafe"
        case .nearAi: "Near AI"
        case .nebius: "Nebius"
        case .nexAgi: "Nex AGI"
        case .nextBit: "NextBit"
        case .nscale: "Nscale"
        case .novita: "Novita"
        case .nvidia: "Nvidia"
        case .ollama: "Ollama"
        case .openAi: "OpenAI"
        case .openInference: "OpenInference"
        case .ornn: "Ornn"
        case .parallel: "Parallel"
        case .parasail: "Parasail"
        case .paretoAlpha: "ParetoAlpha"
        case .paretoInference: "Pareto Inference"
        case .particleAi: "Particle AI"
        case .pearlResearch: "Pearl Research"
        case .poolside: "Poolside"
        case .primaLabs: "PrimaLabs"
        case .primeIntellect: "PrimeIntellect"
        case .perceptron: "Perceptron"
        case .perplexity: "Perplexity"
        case .phala: "Phala"
        case .recraft: "Recraft"
        case .recursive: "Recursive"
        case .reflection: "Reflection"
        case .reka: "Reka"
        case .relace: "Relace"
        case .respan: "Respan"
        case .river: "River"
        case .sailResearch: "Sail Research"
        case .sakanaAi: "Sakana AI"
        case .sambaNova: "SambaNova"
        case .scaleDown: "ScaleDown"
        case .seed: "Seed"
        case .siliconFlow: "SiliconFlow"
        case .sourceful: "Sourceful"
        case .speechify: "Speechify"
        case .stepFun: "StepFun"
        case .stealth: "Stealth"
        case .streamLake: "StreamLake"
        case .subquadratic: "Subquadratic"
        case .switchpoint: "Switchpoint"
        case .tencent: "Tencent"
        case .tenstorrent: "Tenstorrent"
        case .thinkingMachines: "Thinking Machines"
        case .tinfoil: "Tinfoil"
        case .together: "Together"
        case .unbiased: "Unbiased"
        case .upstage: "Upstage"
        case .venice: "Venice"
        case .wafer: "Wafer"
        case .wandB: "WandB"
        case .quiver: "Quiver"
        case .krea: "Krea"
        case .runway: "Runway"
        case .xiaomi: "Xiaomi"
        case .xAi: "xAI"
        case .zAi: "Z.AI"
        case .fakeProvider: "FakeProvider"
        case .other(let value): value
        }
    }
}

extension OpenRouter.PublicZdrEndpoint.Quantization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "int4": .int4
            case "int8": .int8
            case "fp4": .fp4
            case "mxfp4": .mxfp4
            case "nvfp4": .nvfp4
            case "fp6": .fp6
            case "fp8": .fp8
            case "mxfp8": .mxfp8
            case "fp16": .fp16
            case "bf16": .bf16
            case "fp32": .fp32
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .int4: "int4"
        case .int8: "int8"
        case .fp4: "fp4"
        case .mxfp4: "mxfp4"
        case .nvfp4: "nvfp4"
        case .fp6: "fp6"
        case .fp8: "fp8"
        case .mxfp8: "mxfp8"
        case .fp16: "fp16"
        case .bf16: "bf16"
        case .fp32: "fp32"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension OpenRouter.PublicZdrEndpoint.ServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "flex": .flex
            case "priority": .priority
            case "ultrafast": .ultrafast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flex: "flex"
        case .priority: "priority"
        case .ultrafast: "ultrafast"
        case .other(let value): value
        }
    }
}

extension OpenRouter.PublicZdrEndpoint.SupportedParameters {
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

extension OpenRouter.PublicZdrEndpoint {
    public enum ProviderName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hyperbolic
        case modal
        case akashMl
        case ai21
        case aionLabs
        case alchemy
        case alibaba
        case ambient
        case antDigital
        case baidu
        case amazonBedrock
        case amazonNova
        case anthropic
        case anyscale
        case arceeAi
        case assemblyAi
        case atlasCloud
        case avian
        case azure
        case baseTen
        case bytePlus
        case blackForestLabs
        case celeris
        case cerebras
        case chutes
        case cirrascale
        case claudePlatformOnAws
        case clarifai
        case cloudflare
        case cohere
        case confidentialAi
        case coreWeave
        case cosine
        case crucible
        case crusoe
        case darkbloom
        case databricks
        case decart
        case deepgram
        case deepInfra
        case deepSeek
        case dekaLlm
        case digitalOcean
        case doubleword
        case elevenLabs
        case fal
        case featherless
        case fireworks
        case fishAudio
        case friendli
        case gmiCloud
        case google
        case googleAiStudio
        case groq
        case heyGen
        case inception
        case inceptron
        case inferenceNet
        case ionstream
        case infermatic
        case ioNet
        case inferactVLlm
        case inflection
        case inworld
        case juice
        case kt
        case langChain
        case liquid
        case makora
        case mara
        case mancer2
        case meta
        case minimax
        case modelRun
        case mistral
        case modular
        case moonshotAi
        case morph
        case voyageAiByMongoDb
        case typeSafe
        case nearAi
        case nebius
        case nexAgi
        case nextBit
        case nscale
        case novita
        case nvidia
        case ollama
        case openAi
        case openInference
        case ornn
        case parallel
        case parasail
        case paretoAlpha
        case paretoInference
        case particleAi
        case pearlResearch
        case poolside
        case primaLabs
        case primeIntellect
        case perceptron
        case perplexity
        case phala
        case recraft
        case recursive
        case reflection
        case reka
        case relace
        case respan
        case river
        case sailResearch
        case sakanaAi
        case sambaNova
        case scaleDown
        case seed
        case siliconFlow
        case sourceful
        case speechify
        case stepFun
        case stealth
        case streamLake
        case subquadratic
        case switchpoint
        case tencent
        case tenstorrent
        case thinkingMachines
        case tinfoil
        case together
        case unbiased
        case upstage
        case venice
        case wafer
        case wandB
        case quiver
        case krea
        case runway
        case xiaomi
        case xAi
        case zAi
        case fakeProvider
        case other(String)
    }
}

extension OpenRouter.PublicZdrEndpoint {
    public enum Quantization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case int4
        case int8
        case fp4
        case mxfp4
        case nvfp4
        case fp6
        case fp8
        case mxfp8
        case fp16
        case bf16
        case fp32
        case unknown
        case other(String)
    }
}

extension OpenRouter.PublicZdrEndpoint {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flex
        case priority
        case ultrafast
        case other(String)
    }
}

extension OpenRouter.PublicZdrEndpoint {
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

extension OpenRouter.PublicZdrEndpoint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThroughputLast30M: Hashable, Sendable, JSON.Coded {
        public var p50: Double
        public var p75: Double
        public var p90: Double
        public var p99: Double

        public init(p50: Double, p75: Double, p90: Double, p99: Double) {
            self.p50 = p50
            self.p75 = p75
            self.p90 = p90
            self.p99 = p99
        }
    }
}

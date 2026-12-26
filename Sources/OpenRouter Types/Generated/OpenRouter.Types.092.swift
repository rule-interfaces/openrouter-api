public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesStartEvent: Hashable, Sendable, JSON.Coded {
        public var message: OpenRouter.MessagesStartEvent.Message
        public let type: OpenRouter.MessagesStartEvent.TypeValue

        public init(message: OpenRouter.MessagesStartEvent.Message) {
            self.message = message
            self.type = .messageStart
        }

        private init(message: OpenRouter.MessagesStartEvent.Message, type: OpenRouter.MessagesStartEvent.TypeValue) {
            self.message = message
            self.type = type
        }
    }
}

extension OpenRouter.MessagesStartEvent.Message.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Atoma": .atoma
            case "Cent-ML": .centMl
            case "CrofAI": .crofAi
            case "Enfer": .enfer
            case "GoPomelo": .goPomelo
            case "HuggingFace": .huggingFace
            case "Hyperbolic": .hyperbolic
            case "Hyperbolic 2": .hyperbolic2
            case "InoCloud": .inoCloud
            case "Kluster": .kluster
            case "Lambda": .lambda
            case "Lepton": .lepton
            case "Lynn 2": .lynn2
            case "Lynn": .lynn
            case "Mancer": .mancer
            case "Modal": .modal
            case "NCompass": .nCompass
            case "Nineteen": .nineteen
            case "OctoAI": .octoAi
            case "Recursal": .recursal
            case "Replicate": .replicate
            case "SambaNova 2": .sambaNova2
            case "SF Compute": .sfCompute
            case "Targon": .targon
            case "Together 2": .together2
            case "Ubicloud": .ubicloud
            case "01.AI": ._01Ai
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
        case .atoma: "Atoma"
        case .centMl: "Cent-ML"
        case .crofAi: "CrofAI"
        case .enfer: "Enfer"
        case .goPomelo: "GoPomelo"
        case .huggingFace: "HuggingFace"
        case .hyperbolic: "Hyperbolic"
        case .hyperbolic2: "Hyperbolic 2"
        case .inoCloud: "InoCloud"
        case .kluster: "Kluster"
        case .lambda: "Lambda"
        case .lepton: "Lepton"
        case .lynn2: "Lynn 2"
        case .lynn: "Lynn"
        case .mancer: "Mancer"
        case .modal: "Modal"
        case .nCompass: "NCompass"
        case .nineteen: "Nineteen"
        case .octoAi: "OctoAI"
        case .recursal: "Recursal"
        case .replicate: "Replicate"
        case .sambaNova2: "SambaNova 2"
        case .sfCompute: "SF Compute"
        case .targon: "Targon"
        case .together2: "Together 2"
        case .ubicloud: "Ubicloud"
        case ._01Ai: "01.AI"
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

extension OpenRouter.MessagesStartEvent.Message.Role {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesStartEvent.Message.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesStartEvent.Message.Usage.ServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "priority": .priority
            case "batch": .batch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .priority: "priority"
        case .batch: "batch"
        case .other(let value): value
        }
    }
}

extension OpenRouter.MessagesStartEvent.Message.Usage.Speed {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fast": .fast
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fast: "fast"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension OpenRouter.MessagesStartEvent.Message.Usage {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case priority
        case batch
        case other(String)
    }
}

extension OpenRouter.MessagesStartEvent.Message.Usage {
    public enum Speed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fast
        case standard
        case other(String)
    }
}

extension OpenRouter.MessagesStartEvent.Message {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case atoma
        case centMl
        case crofAi
        case enfer
        case goPomelo
        case huggingFace
        case hyperbolic
        case hyperbolic2
        case inoCloud
        case kluster
        case lambda
        case lepton
        case lynn2
        case lynn
        case mancer
        case modal
        case nCompass
        case nineteen
        case octoAi
        case recursal
        case replicate
        case sambaNova2
        case sfCompute
        case targon
        case together2
        case ubicloud
        case _01Ai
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

extension OpenRouter.MessagesStartEvent.Message {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}

extension OpenRouter.MessagesStartEvent.Message {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension OpenRouter.MessagesStartEvent.Message {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var outputTokens: Int64
        public var cacheCreation: OpenRouter.AnthropicCacheCreation?
        public var cacheCreationInputTokens: Int64?
        public var cacheReadInputTokens: Int64?
        public var inferenceGeo: String?
        public var outputTokensDetails: OpenRouter.AnthropicOutputTokensDetails?
        public var serverToolUse: OpenRouter.AnthropicServerToolUsage?
        public var serviceTier: OpenRouter.MessagesStartEvent.Message.Usage.ServiceTier?
        public var iterations: [OpenRouter.AnthropicUsageIteration]?
        public var speed: OpenRouter.MessagesStartEvent.Message.Usage.Speed?

        public init(
            inputTokens: Int64,
            outputTokens: Int64,
            cacheCreation: OpenRouter.AnthropicCacheCreation? = nil,
            cacheCreationInputTokens: Int64? = nil,
            cacheReadInputTokens: Int64? = nil,
            inferenceGeo: String? = nil,
            outputTokensDetails: OpenRouter.AnthropicOutputTokensDetails? = nil,
            serverToolUse: OpenRouter.AnthropicServerToolUsage? = nil,
            serviceTier: OpenRouter.MessagesStartEvent.Message.Usage.ServiceTier? = nil,
            iterations: [OpenRouter.AnthropicUsageIteration]? = nil,
            speed: OpenRouter.MessagesStartEvent.Message.Usage.Speed? = nil
        ) {
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.cacheCreation = cacheCreation
            self.cacheCreationInputTokens = cacheCreationInputTokens
            self.cacheReadInputTokens = cacheReadInputTokens
            self.inferenceGeo = inferenceGeo
            self.outputTokensDetails = outputTokensDetails
            self.serverToolUse = serverToolUse
            self.serviceTier = serviceTier
            self.iterations = iterations
            self.speed = speed
        }
    }
}

extension OpenRouter.MessagesStartEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesStartEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var content: [OpenRouter.ORAnthropicContentBlock]
        public var id: String
        public var model: String
        public let role: OpenRouter.MessagesStartEvent.Message.Role
        public var stopReason: JSON
        public var stopSequence: JSON
        public let type: OpenRouter.MessagesStartEvent.Message.TypeValue
        public var usage: OpenRouter.MessagesStartEvent.Message.Usage
        public var container: OpenRouter.AnthropicContainer?
        public var inputTransformations: [OpenRouter.AnthropicInputTransformation]?
        public var provider: OpenRouter.MessagesStartEvent.Message.Provider?
        public var stopDetails: OpenRouter.AnthropicRefusalStopDetails?

        public init(
            content: [OpenRouter.ORAnthropicContentBlock],
            id: String,
            model: String,
            stopReason: JSON,
            stopSequence: JSON,
            usage: OpenRouter.MessagesStartEvent.Message.Usage,
            container: OpenRouter.AnthropicContainer? = nil,
            inputTransformations: [OpenRouter.AnthropicInputTransformation]? = nil,
            provider: OpenRouter.MessagesStartEvent.Message.Provider? = nil,
            stopDetails: OpenRouter.AnthropicRefusalStopDetails? = nil
        ) {
            self.content = content
            self.id = id
            self.model = model
            self.stopReason = stopReason
            self.stopSequence = stopSequence
            self.usage = usage
            self.container = container
            self.inputTransformations = inputTransformations
            self.provider = provider
            self.stopDetails = stopDetails
            self.role = .assistant
            self.type = .message
        }

        private init(
            content: [OpenRouter.ORAnthropicContentBlock],
            id: String,
            model: String,
            role: OpenRouter.MessagesStartEvent.Message.Role,
            stopReason: JSON,
            stopSequence: JSON,
            type: OpenRouter.MessagesStartEvent.Message.TypeValue,
            usage: OpenRouter.MessagesStartEvent.Message.Usage,
            container: OpenRouter.AnthropicContainer?,
            inputTransformations: [OpenRouter.AnthropicInputTransformation]?,
            provider: OpenRouter.MessagesStartEvent.Message.Provider?,
            stopDetails: OpenRouter.AnthropicRefusalStopDetails?
        ) {
            self.content = content
            self.id = id
            self.model = model
            self.role = role
            self.stopReason = stopReason
            self.stopSequence = stopSequence
            self.type = type
            self.usage = usage
            self.container = container
            self.inputTransformations = inputTransformations
            self.provider = provider
            self.stopDetails = stopDetails
        }
    }
}

extension OpenRouter.MessagesStartEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case messageStart = "message_start"
    }
}

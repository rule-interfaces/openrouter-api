public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBYOKKeyResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.UpdateBYOKKeyResponse.Data

        public init(data: OpenRouter.UpdateBYOKKeyResponse.Data) {
            self.data = data
        }
    }
}

extension OpenRouter.UpdateBYOKKeyResponse.Data.DeclaredRegion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "europe": .europe
            case "us": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .europe: "europe"
        case .us: "us"
        case .other(let value): value
        }
    }
}

extension OpenRouter.UpdateBYOKKeyResponse.Data.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ai21": .ai21
            case "aion-labs": .aionLabs
            case "akashml": .akashml
            case "alchemy": .alchemy
            case "alibaba": .alibaba
            case "amazon-bedrock": .amazonBedrock
            case "amazon-bedrock/claude-on-aws": .amazonBedrockClaudeOnAws
            case "amazon-nova": .amazonNova
            case "ambient": .ambient
            case "antdigital": .antdigital
            case "anthropic": .anthropic
            case "anthropic/2": .anthropic2
            case "anyscale": .anyscale
            case "arcee-ai": .arceeAi
            case "assemblyai": .assemblyai
            case "atlas-cloud": .atlasCloud
            case "avian": .avian
            case "azure": .azure
            case "baidu": .baidu
            case "baseten": .baseten
            case "black-forest-labs": .blackForestLabs
            case "byteplus": .byteplus
            case "celeris": .celeris
            case "cerebras": .cerebras
            case "chutes": .chutes
            case "cirrascale": .cirrascale
            case "clarifai": .clarifai
            case "claude-on-aws": .claudeOnAws
            case "cloudflare": .cloudflare
            case "cohere": .cohere
            case "confidential-ai": .confidentialAi
            case "coreweave": .coreweave
            case "cosine": .cosine
            case "crusoe": .crusoe
            case "darkbloom": .darkbloom
            case "databricks": .databricks
            case "decart": .decart
            case "deepgram": .deepgram
            case "deepinfra": .deepinfra
            case "deepseek": .deepseek
            case "dekallm": .dekallm
            case "digitalocean": .digitalocean
            case "doubleword": .doubleword
            case "elevenlabs": .elevenlabs
            case "fal": .fal
            case "featherless": .featherless
            case "fireworks": .fireworks
            case "fish-audio": .fishAudio
            case "friendli": .friendli
            case "gmicloud": .gmicloud
            case "google-ai-studio": .googleAiStudio
            case "google-vertex": .googleVertex
            case "groq": .groq
            case "heygen": .heygen
            case "hyperbolic": .hyperbolic
            case "inception": .inception
            case "inceptron": .inceptron
            case "inferact-vllm": .inferactVllm
            case "inference-net": .inferenceNet
            case "infermatic": .infermatic
            case "inflection": .inflection
            case "inworld": .inworld
            case "io-net": .ioNet
            case "ionstream": .ionstream
            case "juice": .juice
            case "krea": .krea
            case "kt": .kt
            case "langchain": .langchain
            case "liquid": .liquid
            case "makora": .makora
            case "mancer": .mancer
            case "mara": .mara
            case "meta": .meta
            case "minimax": .minimax
            case "mistral": .mistral
            case "modal": .modal
            case "modelrun": .modelrun
            case "modular": .modular
            case "moonshotai": .moonshotai
            case "morph": .morph
            case "near-ai": .nearAi
            case "nebius": .nebius
            case "nex-agi": .nexAgi
            case "nextbit": .nextbit
            case "novita": .novita
            case "nscale": .nscale
            case "nvidia": .nvidia
            case "ollama": .ollama
            case "open-inference": .openInference
            case "openai": .openai
            case "ornn": .ornn
            case "parallel": .parallel
            case "parasail": .parasail
            case "pareto-alpha": .paretoAlpha
            case "pareto-inference": .paretoInference
            case "particle-ai": .particleAi
            case "pearl-research": .pearlResearch
            case "perceptron": .perceptron
            case "perplexity": .perplexity
            case "phala": .phala
            case "poolside": .poolside
            case "primalabs": .primalabs
            case "primeintellect": .primeintellect
            case "quiver": .quiver
            case "recraft": .recraft
            case "recursive": .recursive
            case "reflection": .reflection
            case "reka": .reka
            case "relace": .relace
            case "respan": .respan
            case "river": .river
            case "runway": .runway
            case "sail-research": .sailResearch
            case "sakana": .sakana
            case "sakana-ai": .sakanaAi
            case "sambanova": .sambanova
            case "scaledown": .scaledown
            case "seed": .seed
            case "siliconflow": .siliconflow
            case "sourceful": .sourceful
            case "speechify": .speechify
            case "stepfun": .stepfun
            case "streamlake": .streamlake
            case "subquadratic": .subquadratic
            case "switchpoint": .switchpoint
            case "tencent": .tencent
            case "tenstorrent": .tenstorrent
            case "thinkingmachines": .thinkingmachines
            case "tinfoil": .tinfoil
            case "together": .together
            case "typesafe": .typesafe
            case "unbiased": .unbiased
            case "upstage": .upstage
            case "venice": .venice
            case "voyageai": .voyageai
            case "wafer": .wafer
            case "wandb": .wandb
            case "wandb-legacy": .wandbLegacy
            case "xai": .xai
            case "xiaomi": .xiaomi
            case "z-ai": .zAi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ai21: "ai21"
        case .aionLabs: "aion-labs"
        case .akashml: "akashml"
        case .alchemy: "alchemy"
        case .alibaba: "alibaba"
        case .amazonBedrock: "amazon-bedrock"
        case .amazonBedrockClaudeOnAws: "amazon-bedrock/claude-on-aws"
        case .amazonNova: "amazon-nova"
        case .ambient: "ambient"
        case .antdigital: "antdigital"
        case .anthropic: "anthropic"
        case .anthropic2: "anthropic/2"
        case .anyscale: "anyscale"
        case .arceeAi: "arcee-ai"
        case .assemblyai: "assemblyai"
        case .atlasCloud: "atlas-cloud"
        case .avian: "avian"
        case .azure: "azure"
        case .baidu: "baidu"
        case .baseten: "baseten"
        case .blackForestLabs: "black-forest-labs"
        case .byteplus: "byteplus"
        case .celeris: "celeris"
        case .cerebras: "cerebras"
        case .chutes: "chutes"
        case .cirrascale: "cirrascale"
        case .clarifai: "clarifai"
        case .claudeOnAws: "claude-on-aws"
        case .cloudflare: "cloudflare"
        case .cohere: "cohere"
        case .confidentialAi: "confidential-ai"
        case .coreweave: "coreweave"
        case .cosine: "cosine"
        case .crusoe: "crusoe"
        case .darkbloom: "darkbloom"
        case .databricks: "databricks"
        case .decart: "decart"
        case .deepgram: "deepgram"
        case .deepinfra: "deepinfra"
        case .deepseek: "deepseek"
        case .dekallm: "dekallm"
        case .digitalocean: "digitalocean"
        case .doubleword: "doubleword"
        case .elevenlabs: "elevenlabs"
        case .fal: "fal"
        case .featherless: "featherless"
        case .fireworks: "fireworks"
        case .fishAudio: "fish-audio"
        case .friendli: "friendli"
        case .gmicloud: "gmicloud"
        case .googleAiStudio: "google-ai-studio"
        case .googleVertex: "google-vertex"
        case .groq: "groq"
        case .heygen: "heygen"
        case .hyperbolic: "hyperbolic"
        case .inception: "inception"
        case .inceptron: "inceptron"
        case .inferactVllm: "inferact-vllm"
        case .inferenceNet: "inference-net"
        case .infermatic: "infermatic"
        case .inflection: "inflection"
        case .inworld: "inworld"
        case .ioNet: "io-net"
        case .ionstream: "ionstream"
        case .juice: "juice"
        case .krea: "krea"
        case .kt: "kt"
        case .langchain: "langchain"
        case .liquid: "liquid"
        case .makora: "makora"
        case .mancer: "mancer"
        case .mara: "mara"
        case .meta: "meta"
        case .minimax: "minimax"
        case .mistral: "mistral"
        case .modal: "modal"
        case .modelrun: "modelrun"
        case .modular: "modular"
        case .moonshotai: "moonshotai"
        case .morph: "morph"
        case .nearAi: "near-ai"
        case .nebius: "nebius"
        case .nexAgi: "nex-agi"
        case .nextbit: "nextbit"
        case .novita: "novita"
        case .nscale: "nscale"
        case .nvidia: "nvidia"
        case .ollama: "ollama"
        case .openInference: "open-inference"
        case .openai: "openai"
        case .ornn: "ornn"
        case .parallel: "parallel"
        case .parasail: "parasail"
        case .paretoAlpha: "pareto-alpha"
        case .paretoInference: "pareto-inference"
        case .particleAi: "particle-ai"
        case .pearlResearch: "pearl-research"
        case .perceptron: "perceptron"
        case .perplexity: "perplexity"
        case .phala: "phala"
        case .poolside: "poolside"
        case .primalabs: "primalabs"
        case .primeintellect: "primeintellect"
        case .quiver: "quiver"
        case .recraft: "recraft"
        case .recursive: "recursive"
        case .reflection: "reflection"
        case .reka: "reka"
        case .relace: "relace"
        case .respan: "respan"
        case .river: "river"
        case .runway: "runway"
        case .sailResearch: "sail-research"
        case .sakana: "sakana"
        case .sakanaAi: "sakana-ai"
        case .sambanova: "sambanova"
        case .scaledown: "scaledown"
        case .seed: "seed"
        case .siliconflow: "siliconflow"
        case .sourceful: "sourceful"
        case .speechify: "speechify"
        case .stepfun: "stepfun"
        case .streamlake: "streamlake"
        case .subquadratic: "subquadratic"
        case .switchpoint: "switchpoint"
        case .tencent: "tencent"
        case .tenstorrent: "tenstorrent"
        case .thinkingmachines: "thinkingmachines"
        case .tinfoil: "tinfoil"
        case .together: "together"
        case .typesafe: "typesafe"
        case .unbiased: "unbiased"
        case .upstage: "upstage"
        case .venice: "venice"
        case .voyageai: "voyageai"
        case .wafer: "wafer"
        case .wandb: "wandb"
        case .wandbLegacy: "wandb-legacy"
        case .xai: "xai"
        case .xiaomi: "xiaomi"
        case .zAi: "z-ai"
        case .other(let value): value
        }
    }
}

extension OpenRouter.UpdateBYOKKeyResponse.Data {
    public enum DeclaredRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case europe
        case us
        case other(String)
    }
}

extension OpenRouter.UpdateBYOKKeyResponse.Data {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ai21
        case aionLabs
        case akashml
        case alchemy
        case alibaba
        case amazonBedrock
        case amazonBedrockClaudeOnAws
        case amazonNova
        case ambient
        case antdigital
        case anthropic
        case anthropic2
        case anyscale
        case arceeAi
        case assemblyai
        case atlasCloud
        case avian
        case azure
        case baidu
        case baseten
        case blackForestLabs
        case byteplus
        case celeris
        case cerebras
        case chutes
        case cirrascale
        case clarifai
        case claudeOnAws
        case cloudflare
        case cohere
        case confidentialAi
        case coreweave
        case cosine
        case crusoe
        case darkbloom
        case databricks
        case decart
        case deepgram
        case deepinfra
        case deepseek
        case dekallm
        case digitalocean
        case doubleword
        case elevenlabs
        case fal
        case featherless
        case fireworks
        case fishAudio
        case friendli
        case gmicloud
        case googleAiStudio
        case googleVertex
        case groq
        case heygen
        case hyperbolic
        case inception
        case inceptron
        case inferactVllm
        case inferenceNet
        case infermatic
        case inflection
        case inworld
        case ioNet
        case ionstream
        case juice
        case krea
        case kt
        case langchain
        case liquid
        case makora
        case mancer
        case mara
        case meta
        case minimax
        case mistral
        case modal
        case modelrun
        case modular
        case moonshotai
        case morph
        case nearAi
        case nebius
        case nexAgi
        case nextbit
        case novita
        case nscale
        case nvidia
        case ollama
        case openInference
        case openai
        case ornn
        case parallel
        case parasail
        case paretoAlpha
        case paretoInference
        case particleAi
        case pearlResearch
        case perceptron
        case perplexity
        case phala
        case poolside
        case primalabs
        case primeintellect
        case quiver
        case recraft
        case recursive
        case reflection
        case reka
        case relace
        case respan
        case river
        case runway
        case sailResearch
        case sakana
        case sakanaAi
        case sambanova
        case scaledown
        case seed
        case siliconflow
        case sourceful
        case speechify
        case stepfun
        case streamlake
        case subquadratic
        case switchpoint
        case tencent
        case tenstorrent
        case thinkingmachines
        case tinfoil
        case together
        case typesafe
        case unbiased
        case upstage
        case venice
        case voyageai
        case wafer
        case wandb
        case wandbLegacy
        case xai
        case xiaomi
        case zAi
        case other(String)
    }
}

extension OpenRouter.UpdateBYOKKeyResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var disabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isByokOnly: Bool
        public var isExclusive: Bool
        public var isFallback: Bool
        public var isRequired: Bool
        public var label: String
        public var provider: OpenRouter.UpdateBYOKKeyResponse.Data.Provider
        public var sortOrder: Int64
        public var allowedApiKeyHashes: [String]?
        public var allowedModels: [String]?
        public var allowedUserIds: [String]?
        public var declaredRegion: OpenRouter.UpdateBYOKKeyResponse.Data.DeclaredRegion?
        public var declaredZdr: Bool?
        public var name: String?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            createdAt: String,
            disabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isByokOnly: Bool,
            isExclusive: Bool,
            isFallback: Bool,
            isRequired: Bool,
            label: String,
            provider: OpenRouter.UpdateBYOKKeyResponse.Data.Provider,
            sortOrder: Int64,
            allowedApiKeyHashes: [String]? = nil,
            allowedModels: [String]? = nil,
            allowedUserIds: [String]? = nil,
            declaredRegion: OpenRouter.UpdateBYOKKeyResponse.Data.DeclaredRegion? = nil,
            declaredZdr: Bool? = nil,
            name: String? = nil,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.createdAt = createdAt
            self.disabled = disabled
            self.id = id
            self.isByokOnly = isByokOnly
            self.isExclusive = isExclusive
            self.isFallback = isFallback
            self.isRequired = isRequired
            self.label = label
            self.provider = provider
            self.sortOrder = sortOrder
            self.allowedApiKeyHashes = allowedApiKeyHashes
            self.allowedModels = allowedModels
            self.allowedUserIds = allowedUserIds
            self.declaredRegion = declaredRegion
            self.declaredZdr = declaredZdr
            self.name = name
            self.workspaceId = workspaceId
        }
    }
}

public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListEndpointsResponse: Hashable, Sendable, JSON.Coded {
        public var architecture: OpenRouter.ListEndpointsResponse.Architecture
        public var created: Int64
        public var description: String
        public var endpoints: [OpenRouter.PublicEndpoint]
        public var id: String
        public var name: String

        public init(architecture: OpenRouter.ListEndpointsResponse.Architecture, created: Int64, description: String, endpoints: [OpenRouter.PublicEndpoint], id: String, name: String) {
            self.architecture = architecture
            self.created = created
            self.description = description
            self.endpoints = endpoints
            self.id = id
            self.name = name
        }
    }
}

extension OpenRouter.ListEndpointsResponse.Architecture.InputModalities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            case "file": .file
            case "audio": .audio
            case "video": .video
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .file: "file"
        case .audio: "audio"
        case .video: "video"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ListEndpointsResponse.Architecture.InstructType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "airoboros": .airoboros
            case "alpaca": .alpaca
            case "alpaca-modif": .alpacaModif
            case "chatml": .chatml
            case "claude": .claude
            case "code-llama": .codeLlama
            case "gemma": .gemma
            case "llama2": .llama2
            case "llama3": .llama3
            case "mistral": .mistral
            case "nemotron": .nemotron
            case "neural": .neural
            case "openchat": .openchat
            case "phi3": .phi3
            case "rwkv": .rwkv
            case "vicuna": .vicuna
            case "zephyr": .zephyr
            case "deepseek-r1": .deepseekR1
            case "deepseek-v3.1": .deepseekV31
            case "qwq": .qwq
            case "qwen3": .qwen3
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .airoboros: "airoboros"
        case .alpaca: "alpaca"
        case .alpacaModif: "alpaca-modif"
        case .chatml: "chatml"
        case .claude: "claude"
        case .codeLlama: "code-llama"
        case .gemma: "gemma"
        case .llama2: "llama2"
        case .llama3: "llama3"
        case .mistral: "mistral"
        case .nemotron: "nemotron"
        case .neural: "neural"
        case .openchat: "openchat"
        case .phi3: "phi3"
        case .rwkv: "rwkv"
        case .vicuna: "vicuna"
        case .zephyr: "zephyr"
        case .deepseekR1: "deepseek-r1"
        case .deepseekV31: "deepseek-v3.1"
        case .qwq: "qwq"
        case .qwen3: "qwen3"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ListEndpointsResponse.Architecture.OutputModalities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            case "embeddings": .embeddings
            case "audio": .audio
            case "video": .video
            case "rerank": .rerank
            case "decisions": .decisions
            case "speech": .speech
            case "transcription": .transcription
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .embeddings: "embeddings"
        case .audio: "audio"
        case .video: "video"
        case .rerank: "rerank"
        case .decisions: "decisions"
        case .speech: "speech"
        case .transcription: "transcription"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ListEndpointsResponse.Architecture.Tokenizer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Router": .router
            case "Media": .media
            case "Other": .other
            case "GPT": .gpt
            case "Claude": .claude
            case "Gemini": .gemini
            case "Gemma": .gemma
            case "Grok": .grok
            case "Cohere": .cohere
            case "Nova": .nova
            case "Qwen": .qwen
            case "Yi": .yi
            case "DeepSeek": .deepSeek
            case "Mistral": .mistral
            case "Llama2": .llama2
            case "Llama3": .llama3
            case "Llama4": .llama4
            case "PaLM": .paLm
            case "RWKV": .rwkv
            case "Qwen3": .qwen3
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .router: "Router"
        case .media: "Media"
        case .other: "Other"
        case .gpt: "GPT"
        case .claude: "Claude"
        case .gemini: "Gemini"
        case .gemma: "Gemma"
        case .grok: "Grok"
        case .cohere: "Cohere"
        case .nova: "Nova"
        case .qwen: "Qwen"
        case .yi: "Yi"
        case .deepSeek: "DeepSeek"
        case .mistral: "Mistral"
        case .llama2: "Llama2"
        case .llama3: "Llama3"
        case .llama4: "Llama4"
        case .paLm: "PaLM"
        case .rwkv: "RWKV"
        case .qwen3: "Qwen3"
        case .otherValue(let value): value
        }
    }
}

extension OpenRouter.ListEndpointsResponse.Architecture {
    public enum InputModalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case file
        case audio
        case video
        case other(String)
    }
}

extension OpenRouter.ListEndpointsResponse.Architecture {
    public enum InstructType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case airoboros
        case alpaca
        case alpacaModif
        case chatml
        case claude
        case codeLlama
        case gemma
        case llama2
        case llama3
        case mistral
        case nemotron
        case neural
        case openchat
        case phi3
        case rwkv
        case vicuna
        case zephyr
        case deepseekR1
        case deepseekV31
        case qwq
        case qwen3
        case other(String)
    }
}

extension OpenRouter.ListEndpointsResponse.Architecture {
    public enum OutputModalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case embeddings
        case audio
        case video
        case rerank
        case decisions
        case speech
        case transcription
        case other(String)
    }
}

extension OpenRouter.ListEndpointsResponse.Architecture {
    public enum Tokenizer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case router
        case media
        case other
        case gpt
        case claude
        case gemini
        case gemma
        case grok
        case cohere
        case nova
        case qwen
        case yi
        case deepSeek
        case mistral
        case llama2
        case llama3
        case llama4
        case paLm
        case rwkv
        case qwen3
        case otherValue(String)
    }
}

extension OpenRouter.ListEndpointsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Architecture: Hashable, Sendable, JSON.Coded {
        public var inputModalities: [OpenRouter.ListEndpointsResponse.Architecture.InputModalities]
        public var outputModalities: [OpenRouter.ListEndpointsResponse.Architecture.OutputModalities]
        public var instructType: OpenRouter.ListEndpointsResponse.Architecture.InstructType?
        public var modality: String?
        public var tokenizer: OpenRouter.ListEndpointsResponse.Architecture.Tokenizer?

        public init(
            inputModalities: [OpenRouter.ListEndpointsResponse.Architecture.InputModalities],
            outputModalities: [OpenRouter.ListEndpointsResponse.Architecture.OutputModalities],
            instructType: OpenRouter.ListEndpointsResponse.Architecture.InstructType? = nil,
            modality: String? = nil,
            tokenizer: OpenRouter.ListEndpointsResponse.Architecture.Tokenizer? = nil
        ) {
            self.inputModalities = inputModalities
            self.outputModalities = outputModalities
            self.instructType = instructType
            self.modality = modality
            self.tokenizer = tokenizer
        }
    }
}

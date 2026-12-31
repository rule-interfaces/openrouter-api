public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelArchitecture: Hashable, Sendable, JSON.Coded {
        public var inputModalities: [OpenRouter.ModelArchitecture.InputModalities]
        public var outputModalities: [OpenRouter.ModelArchitecture.OutputModalities]
        public var instructType: OpenRouter.ModelArchitecture.InstructType?
        public var modality: String?
        public var tokenizer: OpenRouter.ModelArchitecture.Tokenizer?

        public init(
            inputModalities: [OpenRouter.ModelArchitecture.InputModalities],
            outputModalities: [OpenRouter.ModelArchitecture.OutputModalities],
            instructType: OpenRouter.ModelArchitecture.InstructType? = nil,
            modality: String? = nil,
            tokenizer: OpenRouter.ModelArchitecture.Tokenizer? = nil
        ) {
            self.inputModalities = inputModalities
            self.outputModalities = outputModalities
            self.instructType = instructType
            self.modality = modality
            self.tokenizer = tokenizer
        }
    }
}

extension OpenRouter.ModelArchitecture.InputModalities {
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

extension OpenRouter.ModelArchitecture.InstructType {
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

extension OpenRouter.ModelArchitecture.OutputModalities {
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

extension OpenRouter.ModelArchitecture.Tokenizer {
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

extension OpenRouter.ModelArchitecture {
    public enum InputModalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case file
        case audio
        case video
        case other(String)
    }
}

extension OpenRouter.ModelArchitecture {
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

extension OpenRouter.ModelArchitecture {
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

extension OpenRouter.ModelArchitecture {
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

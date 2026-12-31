public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouterContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Videos: Videos.Interface, Sendable {
        public protocol Interface {
            var content: OpenRouterContracts3.Videos.Content { get }
            var models: OpenRouterContracts3.Videos.Models { get }
            func create(
                _ headers: OpenRouterContracts3.Videos.Request.CreateHeaders,
                _ request: OpenRouterContracts3.Videos.Request.Create
            ) async throws(OpenRouter.Failure) -> OpenRouter.VideoGenerationResponse
            func get(jobId: String) async throws(OpenRouter.Failure) -> OpenRouter.VideoGenerationResponse
        }
    }
}

extension OpenRouterContracts3.Videos: HTTP.Interface {}

extension OpenRouterContracts3.Videos.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/videos"
        HTTP.Header.record(OpenRouterContracts3.Videos.Request.CreateHeaders.self)
        HTTP.Body.json(OpenRouterContracts3.Videos.Request.Create.self)
    }
}

extension OpenRouterContracts3.Videos.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/videos/models")
        "api/v1/videos"
        \.jobId
    }
}

extension OpenRouterContracts3.Videos {
    public enum Request {}
}

extension OpenRouterContracts3.Videos.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension OpenRouterContracts3.Videos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var aspectRatio: OpenRouterContracts3.Videos.Request.Create.AspectRatio?
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var creativity: Int64?
        public var duration: Int64?
        public var frameImages: [OpenRouter.FrameImage]?
        public var generateAudio: Bool?
        public var inputReferences: [OpenRouter.InputReference]?
        public var previousJobId: String?
        public var prompt: String?
        public var provider: OpenRouterContracts3.Videos.Request.Create.Provider?
        public var quality: OpenRouterContracts3.Videos.Request.Create.Quality?
        public var resolution: OpenRouterContracts3.Videos.Request.Create.Resolution?
        public var seed: Int64?
        public var sessionId: String?
        public var size: String?
        public var task: OpenRouterContracts3.Videos.Request.Create.Task?
        public var trace: OpenRouter.TraceConfig?
        public var upscaleFactor: Double?
        public var user: String?

        @inline(never)
        public init(
            model: String,
            aspectRatio: OpenRouterContracts3.Videos.Request.Create.AspectRatio? = nil,
            callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            creativity: Int64? = nil,
            duration: Int64? = nil,
            frameImages: [OpenRouter.FrameImage]? = nil,
            generateAudio: Bool? = nil,
            inputReferences: [OpenRouter.InputReference]? = nil,
            previousJobId: String? = nil,
            prompt: String? = nil,
            provider: OpenRouterContracts3.Videos.Request.Create.Provider? = nil,
            quality: OpenRouterContracts3.Videos.Request.Create.Quality? = nil,
            resolution: OpenRouterContracts3.Videos.Request.Create.Resolution? = nil,
            seed: Int64? = nil,
            sessionId: String? = nil,
            size: String? = nil,
            task: OpenRouterContracts3.Videos.Request.Create.Task? = nil,
            trace: OpenRouter.TraceConfig? = nil,
            upscaleFactor: Double? = nil,
            user: String? = nil
        ) {
            self.model = model
            self.aspectRatio = aspectRatio
            self.callbackUrl = callbackUrl
            self.creativity = creativity
            self.duration = duration
            self.frameImages = frameImages
            self.generateAudio = generateAudio
            self.inputReferences = inputReferences
            self.previousJobId = previousJobId
            self.prompt = prompt
            self.provider = provider
            self.quality = quality
            self.resolution = resolution
            self.seed = seed
            self.sessionId = sessionId
            self.size = size
            self.task = task
            self.trace = trace
            self.upscaleFactor = upscaleFactor
            self.user = user
        }
    }
}

extension OpenRouterContracts3.Videos.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OpenRouterContracts3.Videos.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension OpenRouterContracts3.Videos.Request.Create.AspectRatio {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "16:9": ._169
            case "9:16": ._916
            case "1:1": ._11
            case "4:3": ._43
            case "3:4": ._34
            case "3:2": ._32
            case "2:3": ._23
            case "21:9": ._219
            case "9:21": ._921
            case "2:1": ._21
            case "5:2": ._52
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._169: "16:9"
        case ._916: "9:16"
        case ._11: "1:1"
        case ._43: "4:3"
        case ._34: "3:4"
        case ._32: "3:2"
        case ._23: "2:3"
        case ._219: "21:9"
        case ._921: "9:21"
        case ._21: "2:1"
        case ._52: "5:2"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Videos.Request.Create.Provider.DataCollection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "allow": .allow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .allow: "allow"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Videos.Request.Create.Provider.Ignore.Choice {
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

extension OpenRouterContracts3.Videos.Request.Create.Provider.Ignore {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("Hyperbolic"),
                        .string("Modal"),
                        .string("AkashML"),
                        .string("AI21"),
                        .string("AionLabs"),
                        .string("Alchemy"),
                        .string("Alibaba"),
                        .string("Ambient"),
                        .string("Ant Digital"),
                        .string("Baidu"),
                        .string("Amazon Bedrock"),
                        .string("Amazon Nova"),
                        .string("Anthropic"),
                        .string("Anyscale"),
                        .string("Arcee AI"),
                        .string("AssemblyAI"),
                        .string("AtlasCloud"),
                        .string("Avian"),
                        .string("Azure"),
                        .string("BaseTen"),
                        .string("BytePlus"),
                        .string("Black Forest Labs"),
                        .string("Celeris"),
                        .string("Cerebras"),
                        .string("Chutes"),
                        .string("Cirrascale"),
                        .string("Claude Platform on AWS"),
                        .string("Clarifai"),
                        .string("Cloudflare"),
                        .string("Cohere"),
                        .string("Confidential AI"),
                        .string("CoreWeave"),
                        .string("Cosine"),
                        .string("Crucible"),
                        .string("Crusoe"),
                        .string("Darkbloom"),
                        .string("Databricks"),
                        .string("Decart"),
                        .string("Deepgram"),
                        .string("DeepInfra"),
                        .string("DeepSeek"),
                        .string("DekaLLM"),
                        .string("DigitalOcean"),
                        .string("Doubleword"),
                        .string("ElevenLabs"),
                        .string("Fal"),
                        .string("Featherless"),
                        .string("Fireworks"),
                        .string("Fish Audio"),
                        .string("Friendli"),
                        .string("GMICloud"),
                        .string("Google"),
                        .string("Google AI Studio"),
                        .string("Groq"),
                        .string("HeyGen"),
                        .string("Inception"),
                        .string("Inceptron"),
                        .string("InferenceNet"),
                        .string("Ionstream"),
                        .string("Infermatic"),
                        .string("Io Net"),
                        .string("Inferact vLLM"),
                        .string("Inflection"),
                        .string("Inworld"),
                        .string("Juice"),
                        .string("KT"),
                        .string("LangChain"),
                        .string("Liquid"),
                        .string("Makora"),
                        .string("Mara"),
                        .string("Mancer 2"),
                        .string("Meta"),
                        .string("Minimax"),
                        .string("ModelRun"),
                        .string("Mistral"),
                        .string("Modular"),
                        .string("Moonshot AI"),
                        .string("Morph"),
                        .string("VoyageAI by MongoDB"),
                        .string("TypeSafe"),
                        .string("Near AI"),
                        .string("Nebius"),
                        .string("Nex AGI"),
                        .string("NextBit"),
                        .string("Nscale"),
                        .string("Novita"),
                        .string("Nvidia"),
                        .string("Ollama"),
                        .string("OpenAI"),
                        .string("OpenInference"),
                        .string("Ornn"),
                        .string("Parallel"),
                        .string("Parasail"),
                        .string("ParetoAlpha"),
                        .string("Pareto Inference"),
                        .string("Particle AI"),
                        .string("Pearl Research"),
                        .string("Poolside"),
                        .string("PrimaLabs"),
                        .string("PrimeIntellect"),
                        .string("Perceptron"),
                        .string("Perplexity"),
                        .string("Phala"),
                        .string("Recraft"),
                        .string("Recursive"),
                        .string("Reflection"),
                        .string("Reka"),
                        .string("Relace"),
                        .string("Respan"),
                        .string("River"),
                        .string("Sail Research"),
                        .string("Sakana AI"),
                        .string("SambaNova"),
                        .string("ScaleDown"),
                        .string("Seed"),
                        .string("SiliconFlow"),
                        .string("Sourceful"),
                        .string("Speechify"),
                        .string("StepFun"),
                        .string("Stealth"),
                        .string("StreamLake"),
                        .string("Subquadratic"),
                        .string("Switchpoint"),
                        .string("Tencent"),
                        .string("Tenstorrent"),
                        .string("Thinking Machines"),
                        .string("Tinfoil"),
                        .string("Together"),
                        .string("Unbiased"),
                        .string("Upstage"),
                        .string("Venice"),
                        .string("Wafer"),
                        .string("WandB"),
                        .string("Quiver"),
                        .string("Krea"),
                        .string("Runway"),
                        .string("Xiaomi"),
                        .string("xAI"),
                        .string("Z.AI"),
                        .string("FakeProvider"),
                    ].contains(json)
                {
                    return .choice(try OpenRouterContracts3.Videos.Request.Create.Provider.Ignore.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try OpenRouterContracts3.Videos.Request.Create.Provider.Ignore.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts3.Videos.Request.Create.Provider.Ignore {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension OpenRouterContracts3.Videos.Request.Create.Provider.Only.Choice {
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

extension OpenRouterContracts3.Videos.Request.Create.Provider.Only {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("Hyperbolic"),
                        .string("Modal"),
                        .string("AkashML"),
                        .string("AI21"),
                        .string("AionLabs"),
                        .string("Alchemy"),
                        .string("Alibaba"),
                        .string("Ambient"),
                        .string("Ant Digital"),
                        .string("Baidu"),
                        .string("Amazon Bedrock"),
                        .string("Amazon Nova"),
                        .string("Anthropic"),
                        .string("Anyscale"),
                        .string("Arcee AI"),
                        .string("AssemblyAI"),
                        .string("AtlasCloud"),
                        .string("Avian"),
                        .string("Azure"),
                        .string("BaseTen"),
                        .string("BytePlus"),
                        .string("Black Forest Labs"),
                        .string("Celeris"),
                        .string("Cerebras"),
                        .string("Chutes"),
                        .string("Cirrascale"),
                        .string("Claude Platform on AWS"),
                        .string("Clarifai"),
                        .string("Cloudflare"),
                        .string("Cohere"),
                        .string("Confidential AI"),
                        .string("CoreWeave"),
                        .string("Cosine"),
                        .string("Crucible"),
                        .string("Crusoe"),
                        .string("Darkbloom"),
                        .string("Databricks"),
                        .string("Decart"),
                        .string("Deepgram"),
                        .string("DeepInfra"),
                        .string("DeepSeek"),
                        .string("DekaLLM"),
                        .string("DigitalOcean"),
                        .string("Doubleword"),
                        .string("ElevenLabs"),
                        .string("Fal"),
                        .string("Featherless"),
                        .string("Fireworks"),
                        .string("Fish Audio"),
                        .string("Friendli"),
                        .string("GMICloud"),
                        .string("Google"),
                        .string("Google AI Studio"),
                        .string("Groq"),
                        .string("HeyGen"),
                        .string("Inception"),
                        .string("Inceptron"),
                        .string("InferenceNet"),
                        .string("Ionstream"),
                        .string("Infermatic"),
                        .string("Io Net"),
                        .string("Inferact vLLM"),
                        .string("Inflection"),
                        .string("Inworld"),
                        .string("Juice"),
                        .string("KT"),
                        .string("LangChain"),
                        .string("Liquid"),
                        .string("Makora"),
                        .string("Mara"),
                        .string("Mancer 2"),
                        .string("Meta"),
                        .string("Minimax"),
                        .string("ModelRun"),
                        .string("Mistral"),
                        .string("Modular"),
                        .string("Moonshot AI"),
                        .string("Morph"),
                        .string("VoyageAI by MongoDB"),
                        .string("TypeSafe"),
                        .string("Near AI"),
                        .string("Nebius"),
                        .string("Nex AGI"),
                        .string("NextBit"),
                        .string("Nscale"),
                        .string("Novita"),
                        .string("Nvidia"),
                        .string("Ollama"),
                        .string("OpenAI"),
                        .string("OpenInference"),
                        .string("Ornn"),
                        .string("Parallel"),
                        .string("Parasail"),
                        .string("ParetoAlpha"),
                        .string("Pareto Inference"),
                        .string("Particle AI"),
                        .string("Pearl Research"),
                        .string("Poolside"),
                        .string("PrimaLabs"),
                        .string("PrimeIntellect"),
                        .string("Perceptron"),
                        .string("Perplexity"),
                        .string("Phala"),
                        .string("Recraft"),
                        .string("Recursive"),
                        .string("Reflection"),
                        .string("Reka"),
                        .string("Relace"),
                        .string("Respan"),
                        .string("River"),
                        .string("Sail Research"),
                        .string("Sakana AI"),
                        .string("SambaNova"),
                        .string("ScaleDown"),
                        .string("Seed"),
                        .string("SiliconFlow"),
                        .string("Sourceful"),
                        .string("Speechify"),
                        .string("StepFun"),
                        .string("Stealth"),
                        .string("StreamLake"),
                        .string("Subquadratic"),
                        .string("Switchpoint"),
                        .string("Tencent"),
                        .string("Tenstorrent"),
                        .string("Thinking Machines"),
                        .string("Tinfoil"),
                        .string("Together"),
                        .string("Unbiased"),
                        .string("Upstage"),
                        .string("Venice"),
                        .string("Wafer"),
                        .string("WandB"),
                        .string("Quiver"),
                        .string("Krea"),
                        .string("Runway"),
                        .string("Xiaomi"),
                        .string("xAI"),
                        .string("Z.AI"),
                        .string("FakeProvider"),
                    ].contains(json)
                {
                    return .choice(try OpenRouterContracts3.Videos.Request.Create.Provider.Only.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try OpenRouterContracts3.Videos.Request.Create.Provider.Only.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts3.Videos.Request.Create.Provider.Only {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension OpenRouterContracts3.Videos.Request.Create.Provider.Order.Choice {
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

extension OpenRouterContracts3.Videos.Request.Create.Provider.Order {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("Hyperbolic"),
                        .string("Modal"),
                        .string("AkashML"),
                        .string("AI21"),
                        .string("AionLabs"),
                        .string("Alchemy"),
                        .string("Alibaba"),
                        .string("Ambient"),
                        .string("Ant Digital"),
                        .string("Baidu"),
                        .string("Amazon Bedrock"),
                        .string("Amazon Nova"),
                        .string("Anthropic"),
                        .string("Anyscale"),
                        .string("Arcee AI"),
                        .string("AssemblyAI"),
                        .string("AtlasCloud"),
                        .string("Avian"),
                        .string("Azure"),
                        .string("BaseTen"),
                        .string("BytePlus"),
                        .string("Black Forest Labs"),
                        .string("Celeris"),
                        .string("Cerebras"),
                        .string("Chutes"),
                        .string("Cirrascale"),
                        .string("Claude Platform on AWS"),
                        .string("Clarifai"),
                        .string("Cloudflare"),
                        .string("Cohere"),
                        .string("Confidential AI"),
                        .string("CoreWeave"),
                        .string("Cosine"),
                        .string("Crucible"),
                        .string("Crusoe"),
                        .string("Darkbloom"),
                        .string("Databricks"),
                        .string("Decart"),
                        .string("Deepgram"),
                        .string("DeepInfra"),
                        .string("DeepSeek"),
                        .string("DekaLLM"),
                        .string("DigitalOcean"),
                        .string("Doubleword"),
                        .string("ElevenLabs"),
                        .string("Fal"),
                        .string("Featherless"),
                        .string("Fireworks"),
                        .string("Fish Audio"),
                        .string("Friendli"),
                        .string("GMICloud"),
                        .string("Google"),
                        .string("Google AI Studio"),
                        .string("Groq"),
                        .string("HeyGen"),
                        .string("Inception"),
                        .string("Inceptron"),
                        .string("InferenceNet"),
                        .string("Ionstream"),
                        .string("Infermatic"),
                        .string("Io Net"),
                        .string("Inferact vLLM"),
                        .string("Inflection"),
                        .string("Inworld"),
                        .string("Juice"),
                        .string("KT"),
                        .string("LangChain"),
                        .string("Liquid"),
                        .string("Makora"),
                        .string("Mara"),
                        .string("Mancer 2"),
                        .string("Meta"),
                        .string("Minimax"),
                        .string("ModelRun"),
                        .string("Mistral"),
                        .string("Modular"),
                        .string("Moonshot AI"),
                        .string("Morph"),
                        .string("VoyageAI by MongoDB"),
                        .string("TypeSafe"),
                        .string("Near AI"),
                        .string("Nebius"),
                        .string("Nex AGI"),
                        .string("NextBit"),
                        .string("Nscale"),
                        .string("Novita"),
                        .string("Nvidia"),
                        .string("Ollama"),
                        .string("OpenAI"),
                        .string("OpenInference"),
                        .string("Ornn"),
                        .string("Parallel"),
                        .string("Parasail"),
                        .string("ParetoAlpha"),
                        .string("Pareto Inference"),
                        .string("Particle AI"),
                        .string("Pearl Research"),
                        .string("Poolside"),
                        .string("PrimaLabs"),
                        .string("PrimeIntellect"),
                        .string("Perceptron"),
                        .string("Perplexity"),
                        .string("Phala"),
                        .string("Recraft"),
                        .string("Recursive"),
                        .string("Reflection"),
                        .string("Reka"),
                        .string("Relace"),
                        .string("Respan"),
                        .string("River"),
                        .string("Sail Research"),
                        .string("Sakana AI"),
                        .string("SambaNova"),
                        .string("ScaleDown"),
                        .string("Seed"),
                        .string("SiliconFlow"),
                        .string("Sourceful"),
                        .string("Speechify"),
                        .string("StepFun"),
                        .string("Stealth"),
                        .string("StreamLake"),
                        .string("Subquadratic"),
                        .string("Switchpoint"),
                        .string("Tencent"),
                        .string("Tenstorrent"),
                        .string("Thinking Machines"),
                        .string("Tinfoil"),
                        .string("Together"),
                        .string("Unbiased"),
                        .string("Upstage"),
                        .string("Venice"),
                        .string("Wafer"),
                        .string("WandB"),
                        .string("Quiver"),
                        .string("Krea"),
                        .string("Runway"),
                        .string("Xiaomi"),
                        .string("xAI"),
                        .string("Z.AI"),
                        .string("FakeProvider"),
                    ].contains(json)
                {
                    return .choice(try OpenRouterContracts3.Videos.Request.Create.Provider.Order.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try OpenRouterContracts3.Videos.Request.Create.Provider.Order.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts3.Videos.Request.Create.Provider.Order {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension OpenRouterContracts3.Videos.Request.Create.Provider {
    public enum DataCollection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case allow
        case other(String)
    }
}

extension OpenRouterContracts3.Videos.Request.Create.Provider {
    public enum Ignore: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenRouterContracts3.Videos.Request.Create.Provider.Ignore.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouterContracts3.Videos.Request.Create.Provider {
    public enum Only: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenRouterContracts3.Videos.Request.Create.Provider.Only.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouterContracts3.Videos.Request.Create.Provider {
    public enum Order: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenRouterContracts3.Videos.Request.Create.Provider.Order.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouterContracts3.Videos.Request.Create.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Videos.Request.Create.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "360p": ._360P
            case "480p": ._480P
            case "720p": ._720P
            case "768p": ._768P
            case "1080p": ._1080P
            case "1K": ._1K
            case "2K": ._2K
            case "4K": ._4K
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._360P: "360p"
        case ._480P: "480p"
        case ._720P: "720p"
        case ._768P: "768p"
        case ._1080P: "1080p"
        case ._1K: "1K"
        case ._2K: "2K"
        case ._4K: "4K"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Videos.Request.Create.Task {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "generate": .generate
            case "edit": .edit
            case "extend": .extend
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .generate: "generate"
        case .edit: "edit"
        case .extend: "extend"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Videos.Request.Create {
    public enum AspectRatio: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _169
        case _916
        case _11
        case _43
        case _34
        case _32
        case _23
        case _219
        case _921
        case _21
        case _52
        case other(String)
    }
}

extension OpenRouterContracts3.Videos.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provider: Hashable, Sendable, JSON.Coded {
        public var allowFallbacks: Bool?
        public var dataCollection: OpenRouterContracts3.Videos.Request.Create.Provider.DataCollection?
        public var ignore: [OpenRouterContracts3.Videos.Request.Create.Provider.Ignore]?
        public var only: [OpenRouterContracts3.Videos.Request.Create.Provider.Only]?
        public var options: OpenRouter.ProviderOptions?
        public var order: [OpenRouterContracts3.Videos.Request.Create.Provider.Order]?
        public var zdr: Bool?

        @inline(never)
        public init(
            allowFallbacks: Bool? = nil,
            dataCollection: OpenRouterContracts3.Videos.Request.Create.Provider.DataCollection? = nil,
            ignore: [OpenRouterContracts3.Videos.Request.Create.Provider.Ignore]? = nil,
            only: [OpenRouterContracts3.Videos.Request.Create.Provider.Only]? = nil,
            options: OpenRouter.ProviderOptions? = nil,
            order: [OpenRouterContracts3.Videos.Request.Create.Provider.Order]? = nil,
            zdr: Bool? = nil
        ) {
            self.allowFallbacks = allowFallbacks
            self.dataCollection = dataCollection
            self.ignore = ignore
            self.only = only
            self.options = options
            self.order = order
            self.zdr = zdr
        }
    }
}

extension OpenRouterContracts3.Videos.Request.Create {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case high
        case other(String)
    }
}

extension OpenRouterContracts3.Videos.Request.Create {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _360P
        case _480P
        case _720P
        case _768P
        case _1080P
        case _1K
        case _2K
        case _4K
        case other(String)
    }
}

extension OpenRouterContracts3.Videos.Request.Create {
    public enum Task: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generate
        case edit
        case extend
        case other(String)
    }
}

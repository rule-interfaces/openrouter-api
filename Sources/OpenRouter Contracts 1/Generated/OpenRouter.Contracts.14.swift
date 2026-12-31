public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouterContracts1.Audio {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transcriptions: Transcriptions.Interface, Sendable {
        public protocol Interface {
            var models: OpenRouterContracts1.Audio.Transcriptions.Models { get }
            func create(_ request: OpenRouterContracts1.Audio.Transcriptions.Request.Create) async throws(OpenRouter.Failure) -> OpenRouter.STTResponse
            func createMultipart(_ request: OpenRouterContracts1.Audio.Transcriptions.Request.CreateMultipart) async throws(OpenRouter.Failure) -> OpenRouter.STTResponse
        }
    }
}

extension OpenRouterContracts1.Audio.Transcriptions: HTTP.Interface {}

extension OpenRouterContracts1.Audio.Transcriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/audio/transcriptions"
        HTTP.Body.json(OpenRouterContracts1.Audio.Transcriptions.Request.Create.self)
    }
}

extension OpenRouterContracts1.Audio.Transcriptions.CreateMultipart: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/audio/transcriptions"
        HTTP.Body.multipart(OpenRouterContracts1.Audio.Transcriptions.Request.CreateMultipart.self)
    }
}

extension OpenRouterContracts1.Audio.Transcriptions {
    public enum Request {}
}

extension OpenRouterContracts1.Audio.Transcriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var inputAudio: OpenRouter.STTInputAudio
        public var model: String
        public var diarize: Bool?
        public var keyterms: [String]?
        public var language: String?
        public var prompt: String?
        public var provider: OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider?
        public var responseFormat: OpenRouterContracts1.Audio.Transcriptions.Request.Create.ResponseFormat?
        public var sessionId: String?
        public var temperature: Double?
        public var timestampGranularities: [OpenRouterContracts1.Audio.Transcriptions.Request.Create.TimestampGranularities]?
        public var trace: OpenRouter.TraceConfig?
        public var user: String?

        @inline(never)
        public init(
            inputAudio: OpenRouter.STTInputAudio,
            model: String,
            diarize: Bool? = nil,
            keyterms: [String]? = nil,
            language: String? = nil,
            prompt: String? = nil,
            provider: OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider? = nil,
            responseFormat: OpenRouterContracts1.Audio.Transcriptions.Request.Create.ResponseFormat? = nil,
            sessionId: String? = nil,
            temperature: Double? = nil,
            timestampGranularities: [OpenRouterContracts1.Audio.Transcriptions.Request.Create.TimestampGranularities]? = nil,
            trace: OpenRouter.TraceConfig? = nil,
            user: String? = nil
        ) {
            self.inputAudio = inputAudio
            self.model = model
            self.diarize = diarize
            self.keyterms = keyterms
            self.language = language
            self.prompt = prompt
            self.provider = provider
            self.responseFormat = responseFormat
            self.sessionId = sessionId
            self.temperature = temperature
            self.timestampGranularities = timestampGranularities
            self.trace = trace
            self.user = user
        }
    }
}

extension OpenRouterContracts1.Audio.Transcriptions.Request {
    public struct CreateMultipart: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var model: String
        public var file: HTTP.Body.Multipart.File?
        public var diarize: Bool?
        public var keyterms: [String]?
        public var language: String?
        public var prompt: String?
        public var provider: String?
        public var responseFormat: OpenRouterContracts1.Audio.Transcriptions.Request.CreateMultipart.Values.ResponseFormat?
        public var sessionId: String?
        public var sourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var temperature: Double?
        public var timestampGranularities: [OpenRouterContracts1.Audio.Transcriptions.Request.CreateMultipart.Values.TimestampGranularities]?
        public var trace: String?
        public var user: String?

        public init(
            model: String,
            file: HTTP.Body.Multipart.File? = nil,
            diarize: Bool? = nil,
            keyterms: [String]? = nil,
            language: String? = nil,
            prompt: String? = nil,
            provider: String? = nil,
            responseFormat: OpenRouterContracts1.Audio.Transcriptions.Request.CreateMultipart.Values.ResponseFormat? = nil,
            sessionId: String? = nil,
            sourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            temperature: Double? = nil,
            timestampGranularities: [OpenRouterContracts1.Audio.Transcriptions.Request.CreateMultipart.Values.TimestampGranularities]? = nil,
            trace: String? = nil,
            user: String? = nil
        ) {
            self.model = model
            self.file = file
            self.diarize = diarize
            self.keyterms = keyterms
            self.language = language
            self.prompt = prompt
            self.provider = provider
            self.responseFormat = responseFormat
            self.sessionId = sessionId
            self.sourceUrl = sourceUrl
            self.temperature = temperature
            self.timestampGranularities = timestampGranularities
            self.trace = trace
            self.user = user
        }
    }
}

extension OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.DataCollection {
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

extension OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Ignore.Choice {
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

extension OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Ignore {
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
                    return .choice(try OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Ignore.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Ignore.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Ignore {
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

extension OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Only.Choice {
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

extension OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Only {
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
                    return .choice(try OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Only.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Only.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Only {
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

extension OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Order.Choice {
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

extension OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Order {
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
                    return .choice(try OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Order.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Order.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Order {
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

extension OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider {
    public enum DataCollection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case allow
        case other(String)
    }
}

extension OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider {
    public enum Ignore: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Ignore.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider {
    public enum Only: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Only.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider {
    public enum Order: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Order.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouterContracts1.Audio.Transcriptions.Request.Create.ResponseFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "verbose_json": .verboseJson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .verboseJson: "verbose_json"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts1.Audio.Transcriptions.Request.Create.TimestampGranularities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "word": .word
            case "segment": .segment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .word: "word"
        case .segment: "segment"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts1.Audio.Transcriptions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provider: Hashable, Sendable, JSON.Coded {
        public var allowFallbacks: Bool?
        public var dataCollection: OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.DataCollection?
        public var ignore: [OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Ignore]?
        public var only: [OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Only]?
        public var options: OpenRouter.ProviderOptions?
        public var order: [OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Order]?
        public var zdr: Bool?

        @inline(never)
        public init(
            allowFallbacks: Bool? = nil,
            dataCollection: OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.DataCollection? = nil,
            ignore: [OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Ignore]? = nil,
            only: [OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Only]? = nil,
            options: OpenRouter.ProviderOptions? = nil,
            order: [OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider.Order]? = nil,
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

extension OpenRouterContracts1.Audio.Transcriptions.Request.Create {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case verboseJson
        case other(String)
    }
}

extension OpenRouterContracts1.Audio.Transcriptions.Request.Create {
    public enum TimestampGranularities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case word
        case segment
        case other(String)
    }
}

extension OpenRouterContracts1.Audio.Transcriptions.Request.CreateMultipart.Values.ResponseFormat {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Audio.Transcriptions.Request.CreateMultipart.Values.TimestampGranularities {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Audio.Transcriptions.Request.CreateMultipart.Values {
    public enum ResponseFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json
        case verboseJson = "verbose_json"
    }
}

extension OpenRouterContracts1.Audio.Transcriptions.Request.CreateMultipart.Values {
    public enum TimestampGranularities: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case word
        case segment
    }
}

extension OpenRouterContracts1.Audio.Transcriptions.Request.CreateMultipart {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(
            model: values.model,
            file: files["file"]?.first,
            diarize: values.diarize,
            keyterms: values.keyterms,
            language: values.language,
            prompt: values.prompt,
            provider: values.provider,
            responseFormat: values.responseFormat,
            sessionId: values.sessionId,
            sourceUrl: values.sourceUrl,
            temperature: values.temperature,
            timestampGranularities: values.timestampGranularities,
            trace: values.trace,
            user: values.user
        )
    }

    public var values: Values {
        .init(
            model: model,
            diarize: diarize,
            keyterms: keyterms,
            language: language,
            prompt: prompt,
            provider: provider,
            responseFormat: responseFormat,
            sessionId: sessionId,
            sourceUrl: sourceUrl,
            temperature: temperature,
            timestampGranularities: timestampGranularities,
            trace: trace,
            user: user
        )
    }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = file.map { [$0] }
        return parts
    }
}

extension OpenRouterContracts1.Audio.Transcriptions.Request.CreateMultipart {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var model: String
        public var diarize: Bool?
        @Named("keyterms[]")
        public var keyterms: [String]?
        public var language: String?
        public var prompt: String?
        public var provider: String?
        public var responseFormat: OpenRouterContracts1.Audio.Transcriptions.Request.CreateMultipart.Values.ResponseFormat?
        public var sessionId: String?
        public var sourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var temperature: Double?
        @Named("timestamp_granularities[]")
        public var timestampGranularities: [OpenRouterContracts1.Audio.Transcriptions.Request.CreateMultipart.Values.TimestampGranularities]?
        public var trace: String?
        public var user: String?

        public init(
            model: String,
            diarize: Bool? = nil,
            keyterms: [String]? = nil,
            language: String? = nil,
            prompt: String? = nil,
            provider: String? = nil,
            responseFormat: OpenRouterContracts1.Audio.Transcriptions.Request.CreateMultipart.Values.ResponseFormat? = nil,
            sessionId: String? = nil,
            sourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            temperature: Double? = nil,
            timestampGranularities: [OpenRouterContracts1.Audio.Transcriptions.Request.CreateMultipart.Values.TimestampGranularities]? = nil,
            trace: String? = nil,
            user: String? = nil
        ) {
            self.model = model
            self.diarize = diarize
            self.keyterms = keyterms
            self.language = language
            self.prompt = prompt
            self.provider = provider
            self.responseFormat = responseFormat
            self.sessionId = sessionId
            self.sourceUrl = sourceUrl
            self.temperature = temperature
            self.timestampGranularities = timestampGranularities
            self.trace = trace
            self.user = user
        }
    }
}

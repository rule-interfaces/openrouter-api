public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouterContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Embeddings: Embeddings.Interface, Sendable {
        public protocol Interface {
            var models: OpenRouterContracts1.Embeddings.Models { get }
            func create(_ request: OpenRouterContracts1.Embeddings.Request.Create) async throws(OpenRouter.Failure) -> OpenRouterContracts1.Embeddings.Reply.Create
        }
    }
}

extension OpenRouterContracts1.Embeddings: HTTP.Interface {}

extension OpenRouterContracts1.Embeddings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/embeddings"
        HTTP.Body.json(OpenRouterContracts1.Embeddings.Request.Create.self)
    }
}

extension OpenRouterContracts1.Embeddings {
    public enum Request {}
}

extension OpenRouterContracts1.Embeddings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var input: OpenRouterContracts1.Embeddings.Request.Create.Input
        public var model: String
        public var dimensions: Int64?
        public var encodingFormat: OpenRouterContracts1.Embeddings.Request.Create.EncodingFormat?
        public var inputType: String?
        public var provider: OpenRouterContracts1.Embeddings.Request.Create.Provider?
        public var sessionId: String?
        public var trace: OpenRouter.TraceConfig?
        public var user: String?

        public init(
            input: OpenRouterContracts1.Embeddings.Request.Create.Input,
            model: String,
            dimensions: Int64? = nil,
            encodingFormat: OpenRouterContracts1.Embeddings.Request.Create.EncodingFormat? = nil,
            inputType: String? = nil,
            provider: OpenRouterContracts1.Embeddings.Request.Create.Provider? = nil,
            sessionId: String? = nil,
            trace: OpenRouter.TraceConfig? = nil,
            user: String? = nil
        ) {
            self.input = input
            self.model = model
            self.dimensions = dimensions
            self.encodingFormat = encodingFormat
            self.inputType = inputType
            self.provider = provider
            self.sessionId = sessionId
            self.trace = trace
            self.user = user
        }
    }
}

extension OpenRouterContracts1.Embeddings {
    public enum Reply {}
}

extension OpenRouterContracts1.Embeddings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouterContracts1.Embeddings.Reply.Create.Data]
        public var model: String
        public let object: OpenRouterContracts1.Embeddings.Reply.Create.Object
        public var id: String?
        public var usage: OpenRouterContracts1.Embeddings.Reply.Create.Usage?

        public init(data: [OpenRouterContracts1.Embeddings.Reply.Create.Data], model: String, id: String? = nil, usage: OpenRouterContracts1.Embeddings.Reply.Create.Usage? = nil) {
            self.data = data
            self.model = model
            self.id = id
            self.usage = usage
            self.object = .list
        }

        private init(
            data: [OpenRouterContracts1.Embeddings.Reply.Create.Data],
            model: String,
            object: OpenRouterContracts1.Embeddings.Reply.Create.Object,
            id: String?,
            usage: OpenRouterContracts1.Embeddings.Reply.Create.Usage?
        ) {
            self.data = data
            self.model = model
            self.object = object
            self.id = id
            self.usage = usage
        }
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.EncodingFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "float": .float
            case "base64": .base64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .float: "float"
        case .base64: "base64"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.Text.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.Text {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrlValue: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .text(try OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.Text.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_url") {
                    return .imageUrl(try OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("input_audio") { return .contentPartInputAudio(try OpenRouter.ContentPartInputAudio.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_video") { return .contentPartInputVideo(try OpenRouter.ContentPartInputVideo.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .contentPartInputFile(try OpenRouter.ContentPartInputFile.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.Text.coder.json(value)
                case .imageUrl(let value): try OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl.coder.json(value)
                case .contentPartInputAudio(let value): try OpenRouter.ContentPartInputAudio.coder.json(value)
                case .contentPartInputVideo(let value): try OpenRouter.ContentPartInputVideo.coder.json(value)
                case .contentPartInputFile(let value): try OpenRouter.ContentPartInputFile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.Text.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(text: String, type: OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.Text.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var imageUrl: OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl.ImageUrlValue
        public let type: OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl.TypeValue

        public init(imageUrl: OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl.ImageUrlValue) {
            self.imageUrl = imageUrl
            self.type = .imageUrl
        }

        private init(
            imageUrl: OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl.ImageUrlValue,
            type: OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl.TypeValue
        ) {
            self.imageUrl = imageUrl
            self.type = type
        }
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.Text)
        indirect case imageUrl(OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl)
        indirect case contentPartInputAudio(OpenRouter.ContentPartInputAudio)
        indirect case contentPartInputVideo(OpenRouter.ContentPartInputVideo)
        indirect case contentPartInputFile(OpenRouter.ContentPartInputFile)
        case other(JSON)
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textLists(try JSON.Array(JSON.Array(String.coder)).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .numberList(try JSON.Array(Double.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .numberLists(try JSON.Array(JSON.Array(Double.coder)).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .objectList(try JSON.Array(OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .textLists(let value): try JSON.Array(JSON.Array(String.coder)).json(value)
                case .numberList(let value): try JSON.Array(Double.coder).json(value)
                case .numberLists(let value): try JSON.Array(JSON.Array(Double.coder)).json(value)
                case .objectList(let value): try JSON.Array(OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList: Hashable, Sendable, JSON.Coded {
        public var content: [OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content]

        public init(content: [OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content]) {
            self.content = content
        }
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Provider.DataCollection {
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

extension OpenRouterContracts1.Embeddings.Request.Create.Provider.Ignore.Choice {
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

extension OpenRouterContracts1.Embeddings.Request.Create.Provider.Ignore {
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
                    return .choice(try OpenRouterContracts1.Embeddings.Request.Create.Provider.Ignore.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try OpenRouterContracts1.Embeddings.Request.Create.Provider.Ignore.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Provider.Ignore {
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

extension OpenRouterContracts1.Embeddings.Request.Create.Provider.Only.Choice {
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

extension OpenRouterContracts1.Embeddings.Request.Create.Provider.Only {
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
                    return .choice(try OpenRouterContracts1.Embeddings.Request.Create.Provider.Only.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try OpenRouterContracts1.Embeddings.Request.Create.Provider.Only.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Provider.Only {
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

extension OpenRouterContracts1.Embeddings.Request.Create.Provider.Order.Choice {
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

extension OpenRouterContracts1.Embeddings.Request.Create.Provider.Order {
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
                    return .choice(try OpenRouterContracts1.Embeddings.Request.Create.Provider.Order.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try OpenRouterContracts1.Embeddings.Request.Create.Provider.Order.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Provider.Order {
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

extension OpenRouterContracts1.Embeddings.Request.Create.Provider.Quantizations {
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

extension OpenRouterContracts1.Embeddings.Request.Create.Provider.Sort.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "price": .price
            case "throughput": .throughput
            case "latency": .latency
            case "exacto": .exacto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .price: "price"
        case .throughput: "throughput"
        case .latency: "latency"
        case .exacto: "exacto"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Provider.Sort {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("price"), .string("throughput"), .string("latency"), .string("exacto")].contains(json) {
                    return .choice(try OpenRouterContracts1.Embeddings.Request.Create.Provider.Sort.Choice.coder.parse(json: json))
                }
                if json.isObject { return .providerSortConfig(try OpenRouter.ProviderSortConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try OpenRouterContracts1.Embeddings.Request.Create.Provider.Sort.Choice.coder.json(value)
                case .providerSortConfig(let value): try OpenRouter.ProviderSortConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Provider.Sort {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case price
        case throughput
        case latency
        case exacto
        case other(String)
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Provider {
    public enum DataCollection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case allow
        case other(String)
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Provider {
    public enum Ignore: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenRouterContracts1.Embeddings.Request.Create.Provider.Ignore.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Provider {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxPrice: Hashable, Sendable, JSON.Coded {
        public var audio: String?
        public var completion: String?
        public var image: String?
        public var prompt: String?
        public var request: String?

        public init(audio: String? = nil, completion: String? = nil, image: String? = nil, prompt: String? = nil, request: String? = nil) {
            self.audio = audio
            self.completion = completion
            self.image = image
            self.prompt = prompt
            self.request = request
        }
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Provider {
    public enum Only: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenRouterContracts1.Embeddings.Request.Create.Provider.Only.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Provider {
    public enum Order: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenRouterContracts1.Embeddings.Request.Create.Provider.Order.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Provider {
    public enum Quantizations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension OpenRouterContracts1.Embeddings.Request.Create.Provider {
    public enum Sort: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenRouterContracts1.Embeddings.Request.Create.Provider.Sort.Choice)
        indirect case providerSortConfig(OpenRouter.ProviderSortConfig)
        case other(JSON)
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create {
    public enum EncodingFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case float
        case base64
        case other(String)
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case textList([String])
        indirect case textLists([[String]])
        indirect case numberList([Double])
        indirect case numberLists([[Double]])
        indirect case objectList([OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList])
        case other(JSON)
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provider: Hashable, Sendable, JSON.Coded {
        public var allowFallbacks: Bool?
        public var dataCollection: OpenRouterContracts1.Embeddings.Request.Create.Provider.DataCollection?
        public var enforceDistillableText: Bool?
        public var ignore: [OpenRouterContracts1.Embeddings.Request.Create.Provider.Ignore]?
        public var maxPrice: OpenRouterContracts1.Embeddings.Request.Create.Provider.MaxPrice?
        public var only: [OpenRouterContracts1.Embeddings.Request.Create.Provider.Only]?
        public var options: OpenRouter.ProviderOptions?
        public var order: [OpenRouterContracts1.Embeddings.Request.Create.Provider.Order]?
        public var preferredMaxLatency: OpenRouter.PreferredMaxLatency?
        public var preferredMinThroughput: OpenRouter.PreferredMinThroughput?
        public var quantizations: [OpenRouterContracts1.Embeddings.Request.Create.Provider.Quantizations]?
        public var requireParameters: Bool?
        public var sort: OpenRouterContracts1.Embeddings.Request.Create.Provider.Sort?
        public var tee: Bool?
        public var zdr: Bool?

        public init(
            allowFallbacks: Bool? = nil,
            dataCollection: OpenRouterContracts1.Embeddings.Request.Create.Provider.DataCollection? = nil,
            enforceDistillableText: Bool? = nil,
            ignore: [OpenRouterContracts1.Embeddings.Request.Create.Provider.Ignore]? = nil,
            maxPrice: OpenRouterContracts1.Embeddings.Request.Create.Provider.MaxPrice? = nil,
            only: [OpenRouterContracts1.Embeddings.Request.Create.Provider.Only]? = nil,
            options: OpenRouter.ProviderOptions? = nil,
            order: [OpenRouterContracts1.Embeddings.Request.Create.Provider.Order]? = nil,
            preferredMaxLatency: OpenRouter.PreferredMaxLatency? = nil,
            preferredMinThroughput: OpenRouter.PreferredMinThroughput? = nil,
            quantizations: [OpenRouterContracts1.Embeddings.Request.Create.Provider.Quantizations]? = nil,
            requireParameters: Bool? = nil,
            sort: OpenRouterContracts1.Embeddings.Request.Create.Provider.Sort? = nil,
            tee: Bool? = nil,
            zdr: Bool? = nil
        ) {
            self.allowFallbacks = allowFallbacks
            self.dataCollection = dataCollection
            self.enforceDistillableText = enforceDistillableText
            self.ignore = ignore
            self.maxPrice = maxPrice
            self.only = only
            self.options = options
            self.order = order
            self.preferredMaxLatency = preferredMaxLatency
            self.preferredMinThroughput = preferredMinThroughput
            self.quantizations = quantizations
            self.requireParameters = requireParameters
            self.sort = sort
            self.tee = tee
            self.zdr = zdr
        }
    }
}

extension OpenRouterContracts1.Embeddings.Reply.Create.Data.Embedding {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Double.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Double.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts1.Embeddings.Reply.Create.Data.Object {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Embeddings.Reply.Create.Data {
    public enum Embedding: Hashable, Sendable, JSON.Coded {
        indirect case list([Double])
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouterContracts1.Embeddings.Reply.Create.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case embedding
    }
}

extension OpenRouterContracts1.Embeddings.Reply.Create.Object {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Embeddings.Reply.Create.Usage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptTokensDetails: Hashable, Sendable, JSON.Coded {
        public var audioTokens: Int64?
        public var fileTokens: Int64?
        public var imageTokens: Int64?
        public var textTokens: Int64?
        public var videoTokens: Int64?

        public init(audioTokens: Int64? = nil, fileTokens: Int64? = nil, imageTokens: Int64? = nil, textTokens: Int64? = nil, videoTokens: Int64? = nil) {
            self.audioTokens = audioTokens
            self.fileTokens = fileTokens
            self.imageTokens = imageTokens
            self.textTokens = textTokens
            self.videoTokens = videoTokens
        }
    }
}

extension OpenRouterContracts1.Embeddings.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var embedding: OpenRouterContracts1.Embeddings.Reply.Create.Data.Embedding
        public let object: OpenRouterContracts1.Embeddings.Reply.Create.Data.Object
        public var documentIndex: Int64?
        public var index: Int64?

        public init(embedding: OpenRouterContracts1.Embeddings.Reply.Create.Data.Embedding, documentIndex: Int64? = nil, index: Int64? = nil) {
            self.embedding = embedding
            self.documentIndex = documentIndex
            self.index = index
            self.object = .embedding
        }

        private init(embedding: OpenRouterContracts1.Embeddings.Reply.Create.Data.Embedding, object: OpenRouterContracts1.Embeddings.Reply.Create.Data.Object, documentIndex: Int64?, index: Int64?) {
            self.embedding = embedding
            self.object = object
            self.documentIndex = documentIndex
            self.index = index
        }
    }
}

extension OpenRouterContracts1.Embeddings.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension OpenRouterContracts1.Embeddings.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var promptTokens: Int64
        public var totalTokens: Int64
        public var cost: Double?
        public var costDetails: OpenRouter.CostDetails?
        public var isByok: Bool?
        public var promptTokensDetails: OpenRouterContracts1.Embeddings.Reply.Create.Usage.PromptTokensDetails?

        public init(
            promptTokens: Int64,
            totalTokens: Int64,
            cost: Double? = nil,
            costDetails: OpenRouter.CostDetails? = nil,
            isByok: Bool? = nil,
            promptTokensDetails: OpenRouterContracts1.Embeddings.Reply.Create.Usage.PromptTokensDetails? = nil
        ) {
            self.promptTokens = promptTokens
            self.totalTokens = totalTokens
            self.cost = cost
            self.costDetails = costDetails
            self.isByok = isByok
            self.promptTokensDetails = promptTokensDetails
        }
    }
}

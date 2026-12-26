public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouterContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PrivateEndpoints: PrivateEndpoints.Interface, Sendable {
        public protocol Interface {
            func list() async throws(OpenRouter.Failure) -> OpenRouter.ListPrivateEndpointsResponse
            func create(
                _ headers: OpenRouterContracts3.PrivateEndpoints.Request.CreateHeaders,
                _ request: OpenRouterContracts3.PrivateEndpoints.Request.Create
            ) async throws(OpenRouter.Failure) -> OpenRouter.ManagedPrivateEndpointResponse
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(OpenRouter.Failure) -> OpenRouter.PrivateEndpointResponse
            func update(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: OpenRouterContracts3.PrivateEndpoints.Request.Update
            ) async throws(OpenRouter.Failure) -> OpenRouter.PrivateEndpointResponse
            func delete(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: OpenRouterContracts3.PrivateEndpoints.Request.DeleteQuery
            ) async throws(OpenRouter.Failure) -> OpenRouter.DeletePrivateEndpointResponse
            func activate(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(OpenRouter.Failure) -> OpenRouter.ManagedPrivateEndpointResponse
            func disable(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(OpenRouter.Failure) -> OpenRouter.ManagedPrivateEndpointResponse
            func enable(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(OpenRouter.Failure) -> OpenRouter.ManagedPrivateEndpointResponse
            func validate(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: OpenRouterContracts3.PrivateEndpoints.Request.Validate
            ) async throws(OpenRouter.Failure) -> OpenRouter.PrivateEndpointValidationResponse
        }
    }
}

extension OpenRouterContracts3.PrivateEndpoints: HTTP.Interface {}

extension OpenRouterContracts3.PrivateEndpoints.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/private-endpoints"
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/private-endpoints"
        HTTP.Header.record(OpenRouterContracts3.PrivateEndpoints.Request.CreateHeaders.self)
        HTTP.Body.json(OpenRouterContracts3.PrivateEndpoints.Request.Create.self)
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/private-endpoints"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/private-endpoints"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(OpenRouterContracts3.PrivateEndpoints.Request.Update.self)
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/private-endpoints"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(OpenRouterContracts3.PrivateEndpoints.Request.DeleteQuery.self)
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Activate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/private-endpoints"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "activate"
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/private-endpoints"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "disable"
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Enable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/private-endpoints"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "enable"
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Validate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/private-endpoints"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "validate"
        HTTP.Body.json(OpenRouterContracts3.PrivateEndpoints.Request.Validate.self)
    }
}

extension OpenRouterContracts3.PrivateEndpoints {
    public enum Request {}
}

extension OpenRouterContracts3.PrivateEndpoints.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var modelPermaslug: String
        public var providerSlug: String
        public var upstreamModelId: String
        public var activate: OpenRouter.PrivateEndpointActivation?
        public var baseUrl: String?
        public var declaredParameters: [OpenRouterContracts3.PrivateEndpoints.Request.Create.DeclaredParameters]?
        public var declaredRegion: OpenRouterContracts3.PrivateEndpoints.Request.Create.DeclaredRegion?
        public var declaredZdr: Bool?
        public var pricing: OpenRouter.PrivateEndpointPricing?
        public var settings: OpenRouter.UpdatePrivateEndpointSettingsRequest?

        public init(
            modelPermaslug: String,
            providerSlug: String,
            upstreamModelId: String,
            activate: OpenRouter.PrivateEndpointActivation? = nil,
            baseUrl: String? = nil,
            declaredParameters: [OpenRouterContracts3.PrivateEndpoints.Request.Create.DeclaredParameters]? = nil,
            declaredRegion: OpenRouterContracts3.PrivateEndpoints.Request.Create.DeclaredRegion? = nil,
            declaredZdr: Bool? = nil,
            pricing: OpenRouter.PrivateEndpointPricing? = nil,
            settings: OpenRouter.UpdatePrivateEndpointSettingsRequest? = nil
        ) {
            self.modelPermaslug = modelPermaslug
            self.providerSlug = providerSlug
            self.upstreamModelId = upstreamModelId
            self.activate = activate
            self.baseUrl = baseUrl
            self.declaredParameters = declaredParameters
            self.declaredRegion = declaredRegion
            self.declaredZdr = declaredZdr
            self.pricing = pricing
            self.settings = settings
        }
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var baseUrl: String?
        public var declaredParameters: [OpenRouterContracts3.PrivateEndpoints.Request.Update.DeclaredParameters]?
        public var declaredRegion: OpenRouterContracts3.PrivateEndpoints.Request.Update.DeclaredRegion?
        public var declaredZdr: Bool?
        public var pricing: OpenRouterContracts3.PrivateEndpoints.Request.Update.Pricing?
        public var settings: OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings?
        public var upstreamModelId: String?

        public init(
            baseUrl: String? = nil,
            declaredParameters: [OpenRouterContracts3.PrivateEndpoints.Request.Update.DeclaredParameters]? = nil,
            declaredRegion: OpenRouterContracts3.PrivateEndpoints.Request.Update.DeclaredRegion? = nil,
            declaredZdr: Bool? = nil,
            pricing: OpenRouterContracts3.PrivateEndpoints.Request.Update.Pricing? = nil,
            settings: OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings? = nil,
            upstreamModelId: String? = nil
        ) {
            self.baseUrl = baseUrl
            self.declaredParameters = declaredParameters
            self.declaredRegion = declaredRegion
            self.declaredZdr = declaredZdr
            self.pricing = pricing
            self.settings = settings
            self.upstreamModelId = upstreamModelId
        }
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var draftOnly: OpenRouterContracts3.PrivateEndpoints.Request.DeleteQuery.DraftOnly?

        public init(draftOnly: OpenRouterContracts3.PrivateEndpoints.Request.DeleteQuery.DraftOnly? = nil) {
            self.draftOnly = draftOnly
        }
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Validate: Hashable, Sendable, JSON.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OpenRouterContracts3.PrivateEndpoints.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Request.Create.DeclaredParameters {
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
        case .reasoning: "reasoning"
        case .reasoningEffort: "reasoning_effort"
        case .webSearchOptions: "web_search_options"
        case .verbosity: "verbosity"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Request.Create.DeclaredRegion {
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

extension OpenRouterContracts3.PrivateEndpoints.Request.Create {
    public enum DeclaredParameters: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
        case reasoning
        case reasoningEffort
        case webSearchOptions
        case verbosity
        case other(String)
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Request.Create {
    public enum DeclaredRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case europe
        case us
        case other(String)
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Request.Update.DeclaredParameters {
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
        case .reasoning: "reasoning"
        case .reasoningEffort: "reasoning_effort"
        case .webSearchOptions: "web_search_options"
        case .verbosity: "verbosity"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Request.Update.DeclaredRegion {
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

extension OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings.ExcludedParameters {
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

extension OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings.Quantization {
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

extension OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings.Reasoning.ReturnMechanism {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "content-string": .contentString
            case "reasoning-content": .reasoningContent
            case "reasoning": .reasoning
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contentString: "content-string"
        case .reasoningContent: "reasoning-content"
        case .reasoning: "reasoning"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings.Reasoning {
    public enum ReturnMechanism: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contentString
        case reasoningContent
        case reasoning
        case none
        case other(String)
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Completions: Hashable, Sendable, JSON.Coded {
        public var chat: Bool?
        public var text: Bool?

        public init(chat: Bool? = nil, text: Bool? = nil) {
            self.chat = chat
            self.text = text
        }
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings {
    public enum ExcludedParameters: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Inputs: Hashable, Sendable, JSON.Coded {
        public var audio: Bool?
        public var base64Files: Bool?
        public var base64Images: Bool?
        public var fileUrls: Bool?
        public var imageUrls: Bool?

        public init(audio: Bool? = nil, base64Files: Bool? = nil, base64Images: Bool? = nil, fileUrls: Bool? = nil, imageUrls: Bool? = nil) {
            self.audio = audio
            self.base64Files = base64Files
            self.base64Images = base64Images
            self.fileUrls = fileUrls
            self.imageUrls = imageUrls
        }
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings {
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

extension OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reasoning: Hashable, Sendable, JSON.Coded {
        public var returnMechanism: OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings.Reasoning.ReturnMechanism?
        public var supported: Bool?

        public init(returnMechanism: OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings.Reasoning.ReturnMechanism? = nil, supported: Bool? = nil) {
            self.returnMechanism = returnMechanism
            self.supported = supported
        }
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoice: Hashable, Sendable, JSON.Coded {
        public var auto: Bool?
        public var function: Bool?
        public var none: Bool?
        public var required: Bool?

        public init(auto: Bool? = nil, function: Bool? = nil, none: Bool? = nil, required: Bool? = nil) {
            self.auto = auto
            self.function = function
            self.none = none
            self.required = required
        }
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Request.Update {
    public enum DeclaredParameters: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
        case reasoning
        case reasoningEffort
        case webSearchOptions
        case verbosity
        case other(String)
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Request.Update {
    public enum DeclaredRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case europe
        case us
        case other(String)
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pricing: Hashable, Sendable, JSON.Coded {
        public var completion: String
        public var prompt: String
        public var cacheRead: String?
        public var cacheWrite: String?

        public init(completion: String, prompt: String, cacheRead: String? = nil, cacheWrite: String? = nil) {
            self.completion = completion
            self.prompt = prompt
            self.cacheRead = cacheRead
            self.cacheWrite = cacheWrite
        }
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var completions: OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings.Completions?
        public var contextLength: Int64?
        public var excludedParameters: [OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings.ExcludedParameters]?
        public var inputs: OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings.Inputs?
        public var maxCompletionTokens: Int64?
        public var maxPromptTokens: Int64?
        public var promptCaching: OpenRouter.UpdatePrivateEndpointPromptCaching?
        public var quantization: OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings.Quantization?
        public var reasoning: OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings.Reasoning?
        public var toolChoice: OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings.ToolChoice?

        public init(
            completions: OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings.Completions? = nil,
            contextLength: Int64? = nil,
            excludedParameters: [OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings.ExcludedParameters]? = nil,
            inputs: OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings.Inputs? = nil,
            maxCompletionTokens: Int64? = nil,
            maxPromptTokens: Int64? = nil,
            promptCaching: OpenRouter.UpdatePrivateEndpointPromptCaching? = nil,
            quantization: OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings.Quantization? = nil,
            reasoning: OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings.Reasoning? = nil,
            toolChoice: OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings.ToolChoice? = nil
        ) {
            self.completions = completions
            self.contextLength = contextLength
            self.excludedParameters = excludedParameters
            self.inputs = inputs
            self.maxCompletionTokens = maxCompletionTokens
            self.maxPromptTokens = maxPromptTokens
            self.promptCaching = promptCaching
            self.quantization = quantization
            self.reasoning = reasoning
            self.toolChoice = toolChoice
        }
    }
}

extension OpenRouterContracts3.PrivateEndpoints.Request.DeleteQuery.DraftOnly {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.PrivateEndpoints.Request.DeleteQuery {
    public enum DraftOnly: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

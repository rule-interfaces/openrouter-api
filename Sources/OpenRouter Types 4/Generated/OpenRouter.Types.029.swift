public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatePrivateEndpointSettingsRequest: Hashable, Sendable, JSON.Coded {
        public var completions: OpenRouter.UpdatePrivateEndpointSettingsRequest.Completions?
        public var contextLength: Int64?
        public var excludedParameters: [OpenRouter.UpdatePrivateEndpointSettingsRequest.ExcludedParameters]?
        public var inputs: OpenRouter.UpdatePrivateEndpointSettingsRequest.Inputs?
        public var maxCompletionTokens: Int64?
        public var maxPromptTokens: Int64?
        public var promptCaching: OpenRouter.UpdatePrivateEndpointPromptCaching?
        public var quantization: OpenRouter.UpdatePrivateEndpointSettingsRequest.Quantization?
        public var reasoning: OpenRouter.UpdatePrivateEndpointSettingsRequest.Reasoning?
        public var toolChoice: OpenRouter.UpdatePrivateEndpointSettingsRequest.ToolChoice?

        public init(
            completions: OpenRouter.UpdatePrivateEndpointSettingsRequest.Completions? = nil,
            contextLength: Int64? = nil,
            excludedParameters: [OpenRouter.UpdatePrivateEndpointSettingsRequest.ExcludedParameters]? = nil,
            inputs: OpenRouter.UpdatePrivateEndpointSettingsRequest.Inputs? = nil,
            maxCompletionTokens: Int64? = nil,
            maxPromptTokens: Int64? = nil,
            promptCaching: OpenRouter.UpdatePrivateEndpointPromptCaching? = nil,
            quantization: OpenRouter.UpdatePrivateEndpointSettingsRequest.Quantization? = nil,
            reasoning: OpenRouter.UpdatePrivateEndpointSettingsRequest.Reasoning? = nil,
            toolChoice: OpenRouter.UpdatePrivateEndpointSettingsRequest.ToolChoice? = nil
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

extension OpenRouter.UpdatePrivateEndpointSettingsRequest.ExcludedParameters {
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

extension OpenRouter.UpdatePrivateEndpointSettingsRequest.Quantization {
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

extension OpenRouter.UpdatePrivateEndpointSettingsRequest.Reasoning.ReturnMechanism {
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

extension OpenRouter.UpdatePrivateEndpointSettingsRequest.Reasoning {
    public enum ReturnMechanism: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contentString
        case reasoningContent
        case reasoning
        case none
        case other(String)
    }
}

extension OpenRouter.UpdatePrivateEndpointSettingsRequest {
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

extension OpenRouter.UpdatePrivateEndpointSettingsRequest {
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

extension OpenRouter.UpdatePrivateEndpointSettingsRequest {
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

extension OpenRouter.UpdatePrivateEndpointSettingsRequest {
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

extension OpenRouter.UpdatePrivateEndpointSettingsRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reasoning: Hashable, Sendable, JSON.Coded {
        public var returnMechanism: OpenRouter.UpdatePrivateEndpointSettingsRequest.Reasoning.ReturnMechanism?
        public var supported: Bool?

        public init(returnMechanism: OpenRouter.UpdatePrivateEndpointSettingsRequest.Reasoning.ReturnMechanism? = nil, supported: Bool? = nil) {
            self.returnMechanism = returnMechanism
            self.supported = supported
        }
    }
}

extension OpenRouter.UpdatePrivateEndpointSettingsRequest {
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

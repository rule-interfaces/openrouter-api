public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageEndpoint: Hashable, Sendable, JSON.Coded {
        public var allowedPassthroughParameters: [String]
        public var pricing: [OpenRouter.ImagePricingEntry]
        public var providerName: String
        public var providerSlug: String
        public var supportedParameters: [String: OpenRouter.CapabilityDescriptor]
        public var supportsStreaming: Bool
        public var inputImageRole: OpenRouter.ImageEndpoint.InputImageRole?
        public var inputModalities: [OpenRouter.ModelInputModalityV2]?
        public var outputModalities: [OpenRouter.ModelOutputModalityV2]?
        public var providerTag: String?

        public init(
            allowedPassthroughParameters: [String],
            pricing: [OpenRouter.ImagePricingEntry],
            providerName: String,
            providerSlug: String,
            supportedParameters: [String: OpenRouter.CapabilityDescriptor],
            supportsStreaming: Bool,
            inputImageRole: OpenRouter.ImageEndpoint.InputImageRole? = nil,
            inputModalities: [OpenRouter.ModelInputModalityV2]? = nil,
            outputModalities: [OpenRouter.ModelOutputModalityV2]? = nil,
            providerTag: String? = nil
        ) {
            self.allowedPassthroughParameters = allowedPassthroughParameters
            self.pricing = pricing
            self.providerName = providerName
            self.providerSlug = providerSlug
            self.supportedParameters = supportedParameters
            self.supportsStreaming = supportsStreaming
            self.inputImageRole = inputImageRole
            self.inputModalities = inputModalities
            self.outputModalities = outputModalities
            self.providerTag = providerTag
        }
    }
}

extension OpenRouter.ImageEndpoint.InputImageRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "edit": .edit
            case "reference": .reference
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .edit: "edit"
        case .reference: "reference"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ImageEndpoint {
    public enum InputImageRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case edit
        case reference
        case other(String)
    }
}

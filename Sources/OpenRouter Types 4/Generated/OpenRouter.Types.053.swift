public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageModelListItem: Hashable, Sendable, JSON.Coded {
        public var architecture: OpenRouter.ImageModelArchitecture
        public var created: Int64
        public var description: String
        public var endpoints: String
        public var id: String
        public var name: String
        public var supportedParameters: [String: OpenRouter.CapabilityDescriptor]
        public var supportsStreaming: Bool
        public var inputModalities: [OpenRouter.ModelInputModalityV2]?
        public var outputModalities: [OpenRouter.ModelOutputModalityV2]?

        public init(
            architecture: OpenRouter.ImageModelArchitecture,
            created: Int64,
            description: String,
            endpoints: String,
            id: String,
            name: String,
            supportedParameters: [String: OpenRouter.CapabilityDescriptor],
            supportsStreaming: Bool,
            inputModalities: [OpenRouter.ModelInputModalityV2]? = nil,
            outputModalities: [OpenRouter.ModelOutputModalityV2]? = nil
        ) {
            self.architecture = architecture
            self.created = created
            self.description = description
            self.endpoints = endpoints
            self.id = id
            self.name = name
            self.supportedParameters = supportedParameters
            self.supportsStreaming = supportsStreaming
            self.inputModalities = inputModalities
            self.outputModalities = outputModalities
        }
    }
}

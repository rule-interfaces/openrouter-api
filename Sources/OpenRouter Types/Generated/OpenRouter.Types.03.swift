public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptionModelsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.TranscriptionModel]

        public init(data: [OpenRouter.TranscriptionModel]) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptionModel: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var description: String
        public var endpoints: [OpenRouter.TranscriptionModelEndpoint]
        public var id: String
        public var inputModalities: [OpenRouter.ModelInputModalityV2]
        public var name: String
        public var outputModalities: [OpenRouter.ModelOutputModalityV2]

        public init(
            created: Int64,
            description: String,
            endpoints: [OpenRouter.TranscriptionModelEndpoint],
            id: String,
            inputModalities: [OpenRouter.ModelInputModalityV2],
            name: String,
            outputModalities: [OpenRouter.ModelOutputModalityV2]
        ) {
            self.created = created
            self.description = description
            self.endpoints = endpoints
            self.id = id
            self.inputModalities = inputModalities
            self.name = name
            self.outputModalities = outputModalities
        }
    }
}

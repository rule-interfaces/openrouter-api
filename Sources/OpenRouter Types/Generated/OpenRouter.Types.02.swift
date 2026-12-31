public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechModelsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.SpeechModelResponse]

        public init(data: [OpenRouter.SpeechModelResponse]) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechModelResponse: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var description: String
        public var endpoints: [OpenRouter.SpeechModelEndpoint]
        public var id: String
        public var inputModalities: [OpenRouter.SpeechInputModality]
        public var name: String
        public var outputModalities: [OpenRouter.SpeechOutputModality]

        public init(
            created: Int64,
            description: String,
            endpoints: [OpenRouter.SpeechModelEndpoint],
            id: String,
            inputModalities: [OpenRouter.SpeechInputModality],
            name: String,
            outputModalities: [OpenRouter.SpeechOutputModality]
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

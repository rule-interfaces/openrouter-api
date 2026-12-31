public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenerationResponse: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var data: [OpenRouter.ImageGenerationResponse.Data]
        public var expiresAt: Int64?
        public var usage: OpenRouter.ImageGenerationUsage?

        public init(created: Int64, data: [OpenRouter.ImageGenerationResponse.Data], expiresAt: Int64? = nil, usage: OpenRouter.ImageGenerationUsage? = nil) {
            self.created = created
            self.data = data
            self.expiresAt = expiresAt
            self.usage = usage
        }
    }
}

extension OpenRouter.ImageGenerationResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var b64Json: String?
        public var imageEditDetails: [OpenRouter.ImageEditDetail]?
        public var layer: OpenRouter.ImageGenerationLayer?
        public var mediaType: String?
        public var url: String?

        public init(b64Json: String? = nil, imageEditDetails: [OpenRouter.ImageEditDetail]? = nil, layer: OpenRouter.ImageGenerationLayer? = nil, mediaType: String? = nil, url: String? = nil) {
            self.b64Json = b64Json
            self.imageEditDetails = imageEditDetails
            self.layer = layer
            self.mediaType = mediaType
            self.url = url
        }
    }
}

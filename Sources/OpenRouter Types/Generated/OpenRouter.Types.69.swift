public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchImageGenerationResponse: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var data: [OpenRouter.BatchImageGenerationImage]
        public var expiresAt: Int64
        public var id: String?
        public var missingImages: [OpenRouter.BatchImageGenerationMissingImage]?
        public var usage: OpenRouter.ImageGenerationUsage?

        public init(
            created: Int64,
            data: [OpenRouter.BatchImageGenerationImage],
            expiresAt: Int64,
            id: String? = nil,
            missingImages: [OpenRouter.BatchImageGenerationMissingImage]? = nil,
            usage: OpenRouter.ImageGenerationUsage? = nil
        ) {
            self.created = created
            self.data = data
            self.expiresAt = expiresAt
            self.id = id
            self.missingImages = missingImages
            self.usage = usage
        }
    }
}

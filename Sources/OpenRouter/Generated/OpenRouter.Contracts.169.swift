public import Byte
import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Video {
    public struct Content: Sendable {
        package let contract: OpenRouterContracts.API
        package let jobId: String
    }
}

extension OpenRouter.Path.Video {
    public var content: OpenRouter.Path.Video.Content { .init(contract: contract, jobId: jobId) }
}

extension OpenRouter.Path.Video.Content {
    public func get(index: Int64? = nil) async throws(OpenRouter.Failure) -> [Byte] {
        try await self.contract.videos.content.get(jobId: self.jobId, OpenRouterContracts3.Videos.Content.Request.GetQuery(index: index))
    }
}

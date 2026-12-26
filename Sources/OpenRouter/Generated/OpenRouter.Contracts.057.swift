public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter.Path.Generation {
    public struct Feedback: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Generation {
    public var feedback: OpenRouter.Path.Generation.Feedback { .init(contract: contract) }
}

extension OpenRouter.Path.Generation.Feedback {
    public func create(
        category: OpenRouterContracts2.Generation.Feedback.Request.Create.Category,
        generationId: String,
        comment: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.SubmitGenerationFeedbackResponse {
        try await self.contract.generation.feedback.create(OpenRouterContracts2.Generation.Feedback.Request.Create(category: category, generationId: generationId, comment: comment))
    }
}

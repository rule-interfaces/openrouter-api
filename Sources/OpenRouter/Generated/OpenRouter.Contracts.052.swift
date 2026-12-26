public import Coder
public import IETF_RFC_9562
public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter.Path {
    public struct Feedback: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var feedback: OpenRouter.Path.Feedback { .init(contract: contract) }
}

extension OpenRouter.Path.Feedback {
    public func create(
        details: String,
        impact: OpenRouterContracts2.Feedback.Request.Create.Impact,
        summary: String,
        type: OpenRouterContracts2.Feedback.Request.Create.TypeValue,
        actual: String? = nil,
        expected: String? = nil,
        otherType: String? = nil,
        source: OpenRouterContracts2.Feedback.Request.Create.Source? = nil,
        submissionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        task: String? = nil,
        tool: String? = nil,
        topic: String? = nil,
        userConsented: Bool? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ProductFeedbackReceipt {
        try await self.contract.feedback.create(
            OpenRouterContracts2.Feedback.Request.Create(
                details: details,
                impact: impact,
                summary: summary,
                type: type,
                actual: actual,
                expected: expected,
                otherType: otherType,
                source: source,
                submissionId: submissionId,
                task: task,
                tool: tool,
                topic: topic,
                userConsented: userConsented
            )
        )
    }
}

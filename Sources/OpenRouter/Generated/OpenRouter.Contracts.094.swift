public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Keys: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var keys: OpenRouter.Path.Keys { .init(contract: contract) }
}

extension OpenRouter.Path.Keys {
    public func list(
        includeDisabled: Bool? = nil,
        includeExpired: Bool? = nil,
        offset: Int64? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        tag: String? = nil,
        creatorUserId: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouterContracts2.Keys.Reply.List {
        try await self.contract.keys.list(
            OpenRouterContracts2.Keys.Request.ListQuery(
                includeDisabled: includeDisabled,
                includeExpired: includeExpired,
                offset: offset,
                workspaceId: workspaceId,
                tag: tag,
                creatorUserId: creatorUserId
            )
        )
    }

    public func create(
        name: String,
        creatorUserId: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        external: OpenRouterContracts2.Keys.Request.Create.External? = nil,
        includeByokInLimit: Bool? = nil,
        limit: Double? = nil,
        limitReset: OpenRouterContracts2.Keys.Request.Create.LimitReset? = nil,
        tags: [OpenRouterContracts2.Keys.Request.Create.Tags]? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouterContracts2.Keys.Reply.Create {
        try await self.contract.keys.create(
            OpenRouterContracts2.Keys.Request.Create(
                name: name,
                creatorUserId: creatorUserId,
                expiresAt: expiresAt,
                external: external,
                includeByokInLimit: includeByokInLimit,
                limit: limit,
                limitReset: limitReset,
                tags: tags,
                workspaceId: workspaceId
            )
        )
    }
}

public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyTagPolicyRequest: Hashable, Sendable, JSON.Coded {
        public var isAdminDefinedKeysOnly: Bool
        public var isTagsRequiredOnNewKeys: Bool
        public var requiredTagKeys: [String]

        public init(isAdminDefinedKeysOnly: Bool, isTagsRequiredOnNewKeys: Bool, requiredTagKeys: [String]) {
            self.isAdminDefinedKeysOnly = isAdminDefinedKeysOnly
            self.isTagsRequiredOnNewKeys = isTagsRequiredOnNewKeys
            self.requiredTagKeys = requiredTagKeys
        }
    }
}

public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceApiKeyTagPolicy: Hashable, Sendable, JSON.Coded {
        public var effectiveRequiredTagKeys: [String]
        public var isAdminDefinedKeysOnly: Bool
        public var isTagsRequiredOnNewKeys: Bool
        public var requiredTagKeys: [String]

        public init(effectiveRequiredTagKeys: [String], isAdminDefinedKeysOnly: Bool, isTagsRequiredOnNewKeys: Bool, requiredTagKeys: [String]) {
            self.effectiveRequiredTagKeys = effectiveRequiredTagKeys
            self.isAdminDefinedKeysOnly = isAdminDefinedKeysOnly
            self.isTagsRequiredOnNewKeys = isTagsRequiredOnNewKeys
            self.requiredTagKeys = requiredTagKeys
        }
    }
}

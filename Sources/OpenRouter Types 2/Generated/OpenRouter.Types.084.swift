public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PresetDesignatedVersion: Hashable, Sendable, JSON.Coded {
        public var config: JSON
        public var createdAt: String
        public var creatorId: String
        public var id: String
        public var presetId: String
        public var updatedAt: String
        public var version: Int64
        public var systemPrompt: String?

        public init(config: JSON, createdAt: String, creatorId: String, id: String, presetId: String, updatedAt: String, version: Int64, systemPrompt: String? = nil) {
            self.config = config
            self.createdAt = createdAt
            self.creatorId = creatorId
            self.id = id
            self.presetId = presetId
            self.updatedAt = updatedAt
            self.version = version
            self.systemPrompt = systemPrompt
        }
    }
}

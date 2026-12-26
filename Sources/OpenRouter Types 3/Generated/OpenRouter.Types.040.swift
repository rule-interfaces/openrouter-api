public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPresetVersionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.PresetDesignatedVersion?]
        public var totalCount: Int64

        public init(data: [OpenRouter.PresetDesignatedVersion?], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPresetVersionResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.PresetDesignatedVersion?

        public init(data: OpenRouter.PresetDesignatedVersion? = nil) {
            self.data = data
        }
    }
}

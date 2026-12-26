public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePresetFromInferenceResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.PresetWithDesignatedVersion

        public init(data: OpenRouter.PresetWithDesignatedVersion) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPresetResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.PresetWithDesignatedVersion

        public init(data: OpenRouter.PresetWithDesignatedVersion) {
            self.data = data
        }
    }
}

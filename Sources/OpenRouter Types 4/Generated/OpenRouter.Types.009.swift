public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskClassificationResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.TaskClassificationResponse.Data

        public init(data: OpenRouter.TaskClassificationResponse.Data) {
            self.data = data
        }
    }
}

extension OpenRouter.TaskClassificationResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var asOf: String
        public var classifications: [OpenRouter.TaskClassificationItem]
        public var macroCategories: [OpenRouter.TaskClassificationMacroCategory]
        public var windowDays: Int64

        public init(asOf: String, classifications: [OpenRouter.TaskClassificationItem], macroCategories: [OpenRouter.TaskClassificationMacroCategory], windowDays: Int64) {
            self.asOf = asOf
            self.classifications = classifications
            self.macroCategories = macroCategories
            self.windowDays = windowDays
        }
    }
}

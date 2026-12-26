public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelBenchmarks: Hashable, Sendable, JSON.Coded {
        public var designArena: [OpenRouter.DABenchmarkEntry]
        public var artificialAnalysis: OpenRouter.AABenchmarkEntry?

        public init(designArena: [OpenRouter.DABenchmarkEntry], artificialAnalysis: OpenRouter.AABenchmarkEntry? = nil) {
            self.designArena = designArena
            self.artificialAnalysis = artificialAnalysis
        }
    }
}

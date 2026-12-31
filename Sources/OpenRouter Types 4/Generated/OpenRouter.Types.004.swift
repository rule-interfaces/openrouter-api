public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnifiedBenchmarksResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.UnifiedBenchmarksResponse.Data]
        public var meta: OpenRouter.UnifiedBenchmarksMeta

        public init(data: [OpenRouter.UnifiedBenchmarksResponse.Data], meta: OpenRouter.UnifiedBenchmarksMeta) {
            self.data = data
            self.meta = meta
        }
    }
}

extension OpenRouter.UnifiedBenchmarksResponse.Data {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["source"] == .string("openrouter") {
                    do throws(JSON.Error) {
                        return .unifiedBenchmarksSearchItem(try OpenRouter.UnifiedBenchmarksSearchItem.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["source"] == .string("design-arena") { return .unifiedBenchmarksDaItem(try OpenRouter.UnifiedBenchmarksDAItem.coder.parse(json: json)) }
                if json.isObject && json["source"] == .string("openrouter") { return .unifiedBenchmarksOrItem(try OpenRouter.UnifiedBenchmarksORItem.coder.parse(json: json)) }
                if json.isObject && json["source"] == .string("artificial-analysis") { return .unifiedBenchmarksAaItem(try OpenRouter.UnifiedBenchmarksAAItem.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unifiedBenchmarksAaItem(let value): try OpenRouter.UnifiedBenchmarksAAItem.coder.json(value)
                case .unifiedBenchmarksDaItem(let value): try OpenRouter.UnifiedBenchmarksDAItem.coder.json(value)
                case .unifiedBenchmarksOrItem(let value): try OpenRouter.UnifiedBenchmarksORItem.coder.json(value)
                case .unifiedBenchmarksSearchItem(let value): try OpenRouter.UnifiedBenchmarksSearchItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.UnifiedBenchmarksResponse {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case unifiedBenchmarksAaItem(OpenRouter.UnifiedBenchmarksAAItem)
        indirect case unifiedBenchmarksDaItem(OpenRouter.UnifiedBenchmarksDAItem)
        indirect case unifiedBenchmarksOrItem(OpenRouter.UnifiedBenchmarksORItem)
        indirect case unifiedBenchmarksSearchItem(OpenRouter.UnifiedBenchmarksSearchItem)
        case other(JSON)
    }
}

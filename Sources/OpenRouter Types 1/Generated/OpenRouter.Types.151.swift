public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompactionTriggerItem: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.CompactionTriggerItem.TypeValue

        public init() {
            self.type = .compactionTrigger
        }

        private init(type: OpenRouter.CompactionTriggerItem.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.CompactionTriggerItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.CompactionTriggerItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case compactionTrigger = "compaction_trigger"
    }
}

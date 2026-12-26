public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamEventsResponseOutputItemDone: Hashable, Sendable, JSON.Coded {
        public var item: OpenRouter.OutputItems
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.StreamEventsResponseOutputItemDone.TypeValue

        public init(item: OpenRouter.OutputItems, outputIndex: Int64, sequenceNumber: Int64) {
            self.item = item
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseOutputItemDone
        }

        private init(item: OpenRouter.OutputItems, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.StreamEventsResponseOutputItemDone.TypeValue) {
            self.item = item
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.StreamEventsResponseOutputItemDone.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.StreamEventsResponseOutputItemDone {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseOutputItemDone = "response.output_item.done"
    }
}

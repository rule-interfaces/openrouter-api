public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReferenceItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenRouter.ItemReferenceItem.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .itemReference
        }

        private init(id: String, type: OpenRouter.ItemReferenceItem.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension OpenRouter.ItemReferenceItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ItemReferenceItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case itemReference = "item_reference"
    }
}

public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtractionListField: Hashable, Sendable, JSON.Coded {
        public var items: OpenRouter.ExtractionListField.Items
        public let type: OpenRouter.ExtractionListField.TypeValue
        public var decimals: Int64?
        public var instructions: String?
        public var integer: Bool?
        public var nullThreshold: Double?
        public var unit: String?

        public init(items: OpenRouter.ExtractionListField.Items, decimals: Int64? = nil, instructions: String? = nil, integer: Bool? = nil, nullThreshold: Double? = nil, unit: String? = nil) {
            self.items = items
            self.decimals = decimals
            self.instructions = instructions
            self.integer = integer
            self.nullThreshold = nullThreshold
            self.unit = unit
            self.type = .list
        }

        private init(
            items: OpenRouter.ExtractionListField.Items,
            type: OpenRouter.ExtractionListField.TypeValue,
            decimals: Int64?,
            instructions: String?,
            integer: Bool?,
            nullThreshold: Double?,
            unit: String?
        ) {
            self.items = items
            self.type = type
            self.decimals = decimals
            self.instructions = instructions
            self.integer = integer
            self.nullThreshold = nullThreshold
            self.unit = unit
        }
    }
}

extension OpenRouter.ExtractionListField.Items {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "number": .number
            case "date": .date
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .number: "number"
        case .date: "date"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ExtractionListField.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ExtractionListField {
    public enum Items: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case number
        case date
        case other(String)
    }
}

extension OpenRouter.ExtractionListField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

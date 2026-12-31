public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProviderSortConfig: Hashable, Sendable, JSON.Coded {
        public var by: OpenRouter.ProviderSortConfig.By?
        public var partition: OpenRouter.ProviderSortConfig.Partition?

        public init(by: OpenRouter.ProviderSortConfig.By? = nil, partition: OpenRouter.ProviderSortConfig.Partition? = nil) {
            self.by = by
            self.partition = partition
        }
    }
}

extension OpenRouter.ProviderSortConfig.By {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "price": .price
            case "throughput": .throughput
            case "latency": .latency
            case "exacto": .exacto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .price: "price"
        case .throughput: "throughput"
        case .latency: "latency"
        case .exacto: "exacto"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ProviderSortConfig.Partition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "model": .model
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .model: "model"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ProviderSortConfig {
    public enum By: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case price
        case throughput
        case latency
        case exacto
        case other(String)
    }
}

extension OpenRouter.ProviderSortConfig {
    public enum Partition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case model
        case none
        case other(String)
    }
}

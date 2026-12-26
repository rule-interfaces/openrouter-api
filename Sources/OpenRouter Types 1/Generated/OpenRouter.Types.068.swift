public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicThinkingBlockBinding: Hashable, Sendable, JSON.Coded {
        public var mismatchBehavior: OpenRouter.AnthropicThinkingBlockBinding.MismatchBehavior?
        public var prefixMismatchBehavior: OpenRouter.AnthropicThinkingBlockBinding.PrefixMismatchBehavior?

        public init(
            mismatchBehavior: OpenRouter.AnthropicThinkingBlockBinding.MismatchBehavior? = nil,
            prefixMismatchBehavior: OpenRouter.AnthropicThinkingBlockBinding.PrefixMismatchBehavior? = nil
        ) {
            self.mismatchBehavior = mismatchBehavior
            self.prefixMismatchBehavior = prefixMismatchBehavior
        }
    }
}

extension OpenRouter.AnthropicThinkingBlockBinding.MismatchBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "drop_block": .dropBlock
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .dropBlock: "drop_block"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AnthropicThinkingBlockBinding.PrefixMismatchBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "drop_block": .dropBlock
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .dropBlock: "drop_block"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AnthropicThinkingBlockBinding {
    public enum MismatchBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case dropBlock
        case other(String)
    }
}

extension OpenRouter.AnthropicThinkingBlockBinding {
    public enum PrefixMismatchBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case dropBlock
        case other(String)
    }
}

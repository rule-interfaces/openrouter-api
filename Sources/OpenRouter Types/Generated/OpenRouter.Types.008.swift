public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArmorPlugin: Hashable, Sendable, JSON.Coded {
        public let id: OpenRouter.ArmorPlugin.Id
        public var classifierContext: OpenRouter.ArmorContext?
        public var enabled: Bool?
        public var evaluateNativeTools: Bool?
        public var mode: OpenRouter.ArmorPlugin.Mode?
        public var onError: OpenRouter.ArmorPlugin.OnError?
        public var outputMode: OpenRouter.ArmorPlugin.OutputMode?
        public var useCcStyleDefaultRules: Bool?

        public init(
            classifierContext: OpenRouter.ArmorContext? = nil,
            enabled: Bool? = nil,
            evaluateNativeTools: Bool? = nil,
            mode: OpenRouter.ArmorPlugin.Mode? = nil,
            onError: OpenRouter.ArmorPlugin.OnError? = nil,
            outputMode: OpenRouter.ArmorPlugin.OutputMode? = nil,
            useCcStyleDefaultRules: Bool? = nil
        ) {
            self.classifierContext = classifierContext
            self.enabled = enabled
            self.evaluateNativeTools = evaluateNativeTools
            self.mode = mode
            self.onError = onError
            self.outputMode = outputMode
            self.useCcStyleDefaultRules = useCcStyleDefaultRules
            self.id = .armor
        }

        private init(
            id: OpenRouter.ArmorPlugin.Id,
            classifierContext: OpenRouter.ArmorContext?,
            enabled: Bool?,
            evaluateNativeTools: Bool?,
            mode: OpenRouter.ArmorPlugin.Mode?,
            onError: OpenRouter.ArmorPlugin.OnError?,
            outputMode: OpenRouter.ArmorPlugin.OutputMode?,
            useCcStyleDefaultRules: Bool?
        ) {
            self.id = id
            self.classifierContext = classifierContext
            self.enabled = enabled
            self.evaluateNativeTools = evaluateNativeTools
            self.mode = mode
            self.onError = onError
            self.outputMode = outputMode
            self.useCcStyleDefaultRules = useCcStyleDefaultRules
        }
    }
}

extension OpenRouter.ArmorPlugin.Id {
    public var description: String { rawValue }
}

extension OpenRouter.ArmorPlugin.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enforce": .enforce
            case "audit": .audit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enforce: "enforce"
        case .audit: "audit"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ArmorPlugin.OnError {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ArmorPlugin.OutputMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "custom_item": .customItem
            case "claude_code_compatibility": .claudeCodeCompatibility
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .customItem: "custom_item"
        case .claudeCodeCompatibility: "claude_code_compatibility"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ArmorPlugin {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case armor
    }
}

extension OpenRouter.ArmorPlugin {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enforce
        case audit
        case other(String)
    }
}

extension OpenRouter.ArmorPlugin {
    public enum OnError: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case block
        case other(String)
    }
}

extension OpenRouter.ArmorPlugin {
    public enum OutputMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case customItem
        case claudeCodeCompatibility
        case other(String)
    }
}

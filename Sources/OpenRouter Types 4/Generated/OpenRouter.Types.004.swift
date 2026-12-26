public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeferredToolsControl: Hashable, Sendable, JSON.Coded {
        public var profile: OpenRouter.DeferredToolsControl.Profile
        public let `protocol`: OpenRouter.DeferredToolsControl.ProtocolValue
        public var search: OpenRouter.DeferredToolsSearchStrategy
        public let validation: OpenRouter.DeferredToolsControl.Validation
        public var announceCatalogChanges: Bool?
        public var cascadeMode: OpenRouter.DeferredToolsControl.CascadeMode?
        public var hint: String?
        public var interface: OpenRouter.DeferredToolsControl.Interface?
        public var minDeferredTools: Int64?
        public var scope: OpenRouter.DeferredToolsControl.Scope?

        public init(
            profile: OpenRouter.DeferredToolsControl.Profile,
            search: OpenRouter.DeferredToolsSearchStrategy,
            announceCatalogChanges: Bool? = nil,
            cascadeMode: OpenRouter.DeferredToolsControl.CascadeMode? = nil,
            hint: String? = nil,
            interface: OpenRouter.DeferredToolsControl.Interface? = nil,
            minDeferredTools: Int64? = nil,
            scope: OpenRouter.DeferredToolsControl.Scope? = nil
        ) {
            self.profile = profile
            self.search = search
            self.announceCatalogChanges = announceCatalogChanges
            self.cascadeMode = cascadeMode
            self.hint = hint
            self.interface = interface
            self.minDeferredTools = minDeferredTools
            self.scope = scope
            self.`protocol` = .v1
            self.validation = .runtime
        }

        private init(
            profile: OpenRouter.DeferredToolsControl.Profile,
            protocol: OpenRouter.DeferredToolsControl.ProtocolValue,
            search: OpenRouter.DeferredToolsSearchStrategy,
            validation: OpenRouter.DeferredToolsControl.Validation,
            announceCatalogChanges: Bool?,
            cascadeMode: OpenRouter.DeferredToolsControl.CascadeMode?,
            hint: String?,
            interface: OpenRouter.DeferredToolsControl.Interface?,
            minDeferredTools: Int64?,
            scope: OpenRouter.DeferredToolsControl.Scope?
        ) {
            self.profile = profile
            self.`protocol` = `protocol`
            self.search = search
            self.validation = validation
            self.announceCatalogChanges = announceCatalogChanges
            self.cascadeMode = cascadeMode
            self.hint = hint
            self.interface = interface
            self.minDeferredTools = minDeferredTools
            self.scope = scope
        }
    }
}

extension OpenRouter.DeferredToolsControl.CascadeMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "keywords": .keywords
            case "native": .native
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .keywords: "keywords"
        case .native: "native"
        case .other(let value): value
        }
    }
}

extension OpenRouter.DeferredToolsControl.Interface {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wrappers": .wrappers
            case "code_mode": .codeMode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wrappers: "wrappers"
        case .codeMode: "code_mode"
        case .other(let value): value
        }
    }
}

extension OpenRouter.DeferredToolsControl.Profile {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "portable": .portable
            case "universal": .universal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .portable: "portable"
        case .universal: "universal"
        case .other(let value): value
        }
    }
}

extension OpenRouter.DeferredToolsControl.ProtocolValue {
    public var description: String { rawValue }
}

extension OpenRouter.DeferredToolsControl.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "mcp": .mcp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .mcp: "mcp"
        case .other(let value): value
        }
    }
}

extension OpenRouter.DeferredToolsControl.Validation {
    public var description: String { rawValue }
}

extension OpenRouter.DeferredToolsControl {
    public enum CascadeMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keywords
        case native
        case other(String)
    }
}

extension OpenRouter.DeferredToolsControl {
    public enum Interface: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wrappers
        case codeMode
        case other(String)
    }
}

extension OpenRouter.DeferredToolsControl {
    public enum Profile: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case portable
        case universal
        case other(String)
    }
}

extension OpenRouter.DeferredToolsControl {
    public enum ProtocolValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v1
    }
}

extension OpenRouter.DeferredToolsControl {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case mcp
        case other(String)
    }
}

extension OpenRouter.DeferredToolsControl {
    public enum Validation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case runtime
    }
}

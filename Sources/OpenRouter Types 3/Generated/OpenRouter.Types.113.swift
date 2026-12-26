public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArmorAutoMode: Hashable, Sendable, JSON.Coded {
        public var allow: [OpenRouter.ArmorAutoMode.Allow]?
        public var environment: [OpenRouter.ArmorAutoMode.Environment]?
        public var hardDeny: [OpenRouter.ArmorAutoMode.HardDeny]?
        public var softDeny: [OpenRouter.ArmorAutoMode.SoftDeny]?

        public init(
            allow: [OpenRouter.ArmorAutoMode.Allow]? = nil,
            environment: [OpenRouter.ArmorAutoMode.Environment]? = nil,
            hardDeny: [OpenRouter.ArmorAutoMode.HardDeny]? = nil,
            softDeny: [OpenRouter.ArmorAutoMode.SoftDeny]? = nil
        ) {
            self.allow = allow
            self.environment = environment
            self.hardDeny = hardDeny
            self.softDeny = softDeny
        }
    }
}

extension OpenRouter.ArmorAutoMode.Allow {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenRouter.has(json, ["id", "instructions"]) { return .armorRule(try OpenRouter.ArmorRule.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .armorRule(let value): try OpenRouter.ArmorRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ArmorAutoMode.Environment {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenRouter.has(json, ["name", "value"]) { return .armorEnvironmentEntry(try OpenRouter.ArmorEnvironmentEntry.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .armorEnvironmentEntry(let value): try OpenRouter.ArmorEnvironmentEntry.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ArmorAutoMode.HardDeny {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenRouter.has(json, ["id", "instructions"]) { return .armorRule(try OpenRouter.ArmorRule.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .armorRule(let value): try OpenRouter.ArmorRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ArmorAutoMode.SoftDeny {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenRouter.has(json, ["id", "instructions"]) { return .armorRule(try OpenRouter.ArmorRule.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .armorRule(let value): try OpenRouter.ArmorRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ArmorAutoMode {
    public enum Allow: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case armorRule(OpenRouter.ArmorRule)
        case other(JSON)
    }
}

extension OpenRouter.ArmorAutoMode {
    public enum Environment: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case armorEnvironmentEntry(OpenRouter.ArmorEnvironmentEntry)
        case other(JSON)
    }
}

extension OpenRouter.ArmorAutoMode {
    public enum HardDeny: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case armorRule(OpenRouter.ArmorRule)
        case other(JSON)
    }
}

extension OpenRouter.ArmorAutoMode {
    public enum SoftDeny: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case armorRule(OpenRouter.ArmorRule)
        case other(JSON)
    }
}

public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum CapabilityDescriptor: Hashable, Sendable, JSON.Coded {
        indirect case enumCapability(OpenRouter.EnumCapability)
        indirect case rangeCapability(OpenRouter.RangeCapability)
        indirect case booleanCapability(OpenRouter.BooleanCapability)
        case other(JSON)
    }
}

extension OpenRouter.CapabilityDescriptor {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("range") { return .rangeCapability(try OpenRouter.RangeCapability.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("enum") { return .enumCapability(try OpenRouter.EnumCapability.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("boolean") { return .booleanCapability(try OpenRouter.BooleanCapability.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .enumCapability(let value): try OpenRouter.EnumCapability.coder.json(value)
                case .rangeCapability(let value): try OpenRouter.RangeCapability.coder.json(value)
                case .booleanCapability(let value): try OpenRouter.BooleanCapability.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    public enum ShellServerToolEnvironment: Hashable, Sendable, JSON.Coded {
        indirect case containerAutoEnvironment(OpenRouter.ContainerAutoEnvironment)
        indirect case containerReferenceEnvironment(OpenRouter.ContainerReferenceEnvironment)
        case other(JSON)
    }
}

extension OpenRouter.ShellServerToolEnvironment {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("container_reference") { return .containerReferenceEnvironment(try OpenRouter.ContainerReferenceEnvironment.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("container_auto") { return .containerAutoEnvironment(try OpenRouter.ContainerAutoEnvironment.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .containerAutoEnvironment(let value): try OpenRouter.ContainerAutoEnvironment.coder.json(value)
                case .containerReferenceEnvironment(let value): try OpenRouter.ContainerReferenceEnvironment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

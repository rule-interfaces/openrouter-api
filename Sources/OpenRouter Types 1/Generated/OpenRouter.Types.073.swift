public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreterServerTool: Hashable, Sendable, JSON.Coded {
        public var container: OpenRouter.CodeInterpreterServerTool.Container
        public let type: OpenRouter.CodeInterpreterServerTool.TypeValue

        public init(container: OpenRouter.CodeInterpreterServerTool.Container) {
            self.container = container
            self.type = .codeInterpreter
        }

        private init(container: OpenRouter.CodeInterpreterServerTool.Container, type: OpenRouter.CodeInterpreterServerTool.TypeValue) {
            self.container = container
            self.type = type
        }
    }
}

extension OpenRouter.CodeInterpreterServerTool.Container.Auto.MemoryLimit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1g": ._1G
            case "4g": ._4G
            case "16g": ._16G
            case "64g": ._64G
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1G: "1g"
        case ._4G: "4g"
        case ._16G: "16g"
        case ._64G: "64g"
        case .other(let value): value
        }
    }
}

extension OpenRouter.CodeInterpreterServerTool.Container.Auto.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.CodeInterpreterServerTool.Container.Auto {
    public enum MemoryLimit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1G
        case _4G
        case _16G
        case _64G
        case other(String)
    }
}

extension OpenRouter.CodeInterpreterServerTool.Container.Auto {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case auto
    }
}

extension OpenRouter.CodeInterpreterServerTool.Container {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("auto") { return .auto(try OpenRouter.CodeInterpreterServerTool.Container.Auto.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .auto(let value): try OpenRouter.CodeInterpreterServerTool.Container.Auto.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.CodeInterpreterServerTool.Container {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Auto: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.CodeInterpreterServerTool.Container.Auto.TypeValue
        public var fileIds: [String]?
        public var memoryLimit: OpenRouter.CodeInterpreterServerTool.Container.Auto.MemoryLimit?

        public init(fileIds: [String]? = nil, memoryLimit: OpenRouter.CodeInterpreterServerTool.Container.Auto.MemoryLimit? = nil) {
            self.fileIds = fileIds
            self.memoryLimit = memoryLimit
            self.type = .auto
        }

        private init(type: OpenRouter.CodeInterpreterServerTool.Container.Auto.TypeValue, fileIds: [String]?, memoryLimit: OpenRouter.CodeInterpreterServerTool.Container.Auto.MemoryLimit?) {
            self.type = type
            self.fileIds = fileIds
            self.memoryLimit = memoryLimit
        }
    }
}

extension OpenRouter.CodeInterpreterServerTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.CodeInterpreterServerTool {
    public enum Container: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case auto(OpenRouter.CodeInterpreterServerTool.Container.Auto)
        case other(JSON)
    }
}

extension OpenRouter.CodeInterpreterServerTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeInterpreter = "code_interpreter"
    }
}

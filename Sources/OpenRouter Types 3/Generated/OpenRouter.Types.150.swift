public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum ProviderRoutingProblem: Hashable, Sendable, JSON.Coded {
        indirect case providerNotFound(OpenRouter.ProviderRoutingProblem.ProviderNotFound)
        indirect case endpointNotFound(OpenRouter.ProviderRoutingProblem.EndpointNotFound)
        indirect case typeNotSupported(OpenRouter.ProviderRoutingProblem.TypeNotSupported)
        indirect case modelNotFound(OpenRouter.ProviderRoutingProblem.ModelNotFound)
        indirect case modelNotServed(OpenRouter.ProviderRoutingProblem.ModelNotServed)
        case other(JSON)
    }
}

extension OpenRouter.ProviderRoutingProblem.ProviderNotFound.Code {
    public var description: String { rawValue }
}

extension OpenRouter.ProviderRoutingProblem.ProviderNotFound.Entry.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "byok": .byok
            case "onprem": .onprem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .byok: "byok"
        case .onprem: "onprem"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ProviderRoutingProblem.ProviderNotFound.Entry {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case byok
        case onprem
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingProblem.ProviderNotFound {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case providerNotFound = "provider_not_found"
    }
}

extension OpenRouter.ProviderRoutingProblem.ProviderNotFound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entry: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var type: OpenRouter.ProviderRoutingProblem.ProviderNotFound.Entry.TypeValue

        public init(provider: String, type: OpenRouter.ProviderRoutingProblem.ProviderNotFound.Entry.TypeValue) {
            self.provider = provider
            self.type = type
        }
    }
}

extension OpenRouter.ProviderRoutingProblem.EndpointNotFound.Code {
    public var description: String { rawValue }
}

extension OpenRouter.ProviderRoutingProblem.EndpointNotFound.Entry.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "byok": .byok
            case "onprem": .onprem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .byok: "byok"
        case .onprem: "onprem"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ProviderRoutingProblem.EndpointNotFound.Entry {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case byok
        case onprem
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingProblem.EndpointNotFound {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case endpointNotFound = "endpoint_not_found"
    }
}

extension OpenRouter.ProviderRoutingProblem.EndpointNotFound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entry: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var type: OpenRouter.ProviderRoutingProblem.EndpointNotFound.Entry.TypeValue

        public init(provider: String, type: OpenRouter.ProviderRoutingProblem.EndpointNotFound.Entry.TypeValue) {
            self.provider = provider
            self.type = type
        }
    }
}

extension OpenRouter.ProviderRoutingProblem.TypeNotSupported.Code {
    public var description: String { rawValue }
}

extension OpenRouter.ProviderRoutingProblem.TypeNotSupported.Entry.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "byok": .byok
            case "onprem": .onprem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .byok: "byok"
        case .onprem: "onprem"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ProviderRoutingProblem.TypeNotSupported.Entry {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case byok
        case onprem
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingProblem.TypeNotSupported {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case typeNotSupported = "type_not_supported"
    }
}

extension OpenRouter.ProviderRoutingProblem.TypeNotSupported {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entry: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var type: OpenRouter.ProviderRoutingProblem.TypeNotSupported.Entry.TypeValue

        public init(provider: String, type: OpenRouter.ProviderRoutingProblem.TypeNotSupported.Entry.TypeValue) {
            self.provider = provider
            self.type = type
        }
    }
}

extension OpenRouter.ProviderRoutingProblem.ModelNotFound.Code {
    public var description: String { rawValue }
}

extension OpenRouter.ProviderRoutingProblem.ModelNotFound {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case modelNotFound = "model_not_found"
    }
}

extension OpenRouter.ProviderRoutingProblem.ModelNotServed.Code {
    public var description: String { rawValue }
}

extension OpenRouter.ProviderRoutingProblem.ModelNotServed.List.Level {
    public var description: String { rawValue }
}

extension OpenRouter.ProviderRoutingProblem.ModelNotServed.List {
    public enum Level: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}

extension OpenRouter.ProviderRoutingProblem.ModelNotServed {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case modelNotServed = "model_not_served"
    }
}

extension OpenRouter.ProviderRoutingProblem.ModelNotServed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let level: OpenRouter.ProviderRoutingProblem.ModelNotServed.List.Level

        public init() {
            self.level = .`default`
        }

        private init(level: OpenRouter.ProviderRoutingProblem.ModelNotServed.List.Level) {
            self.level = level
        }
    }
}

extension OpenRouter.ProviderRoutingProblem {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["code"] == .string("provider_not_found") { return .providerNotFound(try OpenRouter.ProviderRoutingProblem.ProviderNotFound.coder.parse(json: json)) }
                if json.isObject && json["code"] == .string("endpoint_not_found") { return .endpointNotFound(try OpenRouter.ProviderRoutingProblem.EndpointNotFound.coder.parse(json: json)) }
                if json.isObject && json["code"] == .string("type_not_supported") { return .typeNotSupported(try OpenRouter.ProviderRoutingProblem.TypeNotSupported.coder.parse(json: json)) }
                if json.isObject && json["code"] == .string("model_not_served") { return .modelNotServed(try OpenRouter.ProviderRoutingProblem.ModelNotServed.coder.parse(json: json)) }
                if json.isObject && json["code"] == .string("model_not_found") { return .modelNotFound(try OpenRouter.ProviderRoutingProblem.ModelNotFound.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .providerNotFound(let value): try OpenRouter.ProviderRoutingProblem.ProviderNotFound.coder.json(value)
                case .endpointNotFound(let value): try OpenRouter.ProviderRoutingProblem.EndpointNotFound.coder.json(value)
                case .typeNotSupported(let value): try OpenRouter.ProviderRoutingProblem.TypeNotSupported.coder.json(value)
                case .modelNotFound(let value): try OpenRouter.ProviderRoutingProblem.ModelNotFound.coder.json(value)
                case .modelNotServed(let value): try OpenRouter.ProviderRoutingProblem.ModelNotServed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ProviderRoutingProblem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProviderNotFound: Hashable, Sendable, JSON.Coded {
        public let code: OpenRouter.ProviderRoutingProblem.ProviderNotFound.Code
        public var entry: OpenRouter.ProviderRoutingProblem.ProviderNotFound.Entry
        public var list: OpenRouter.ProviderRoutingListRef

        public init(entry: OpenRouter.ProviderRoutingProblem.ProviderNotFound.Entry, list: OpenRouter.ProviderRoutingListRef) {
            self.entry = entry
            self.list = list
            self.code = .providerNotFound
        }

        private init(code: OpenRouter.ProviderRoutingProblem.ProviderNotFound.Code, entry: OpenRouter.ProviderRoutingProblem.ProviderNotFound.Entry, list: OpenRouter.ProviderRoutingListRef) {
            self.code = code
            self.entry = entry
            self.list = list
        }
    }
}

extension OpenRouter.ProviderRoutingProblem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointNotFound: Hashable, Sendable, JSON.Coded {
        public let code: OpenRouter.ProviderRoutingProblem.EndpointNotFound.Code
        public var entry: OpenRouter.ProviderRoutingProblem.EndpointNotFound.Entry
        public var list: OpenRouter.ProviderRoutingListRef

        public init(entry: OpenRouter.ProviderRoutingProblem.EndpointNotFound.Entry, list: OpenRouter.ProviderRoutingListRef) {
            self.entry = entry
            self.list = list
            self.code = .endpointNotFound
        }

        private init(code: OpenRouter.ProviderRoutingProblem.EndpointNotFound.Code, entry: OpenRouter.ProviderRoutingProblem.EndpointNotFound.Entry, list: OpenRouter.ProviderRoutingListRef) {
            self.code = code
            self.entry = entry
            self.list = list
        }
    }
}

extension OpenRouter.ProviderRoutingProblem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeNotSupported: Hashable, Sendable, JSON.Coded {
        public let code: OpenRouter.ProviderRoutingProblem.TypeNotSupported.Code
        public var entry: OpenRouter.ProviderRoutingProblem.TypeNotSupported.Entry
        public var list: OpenRouter.ProviderRoutingListRef

        public init(entry: OpenRouter.ProviderRoutingProblem.TypeNotSupported.Entry, list: OpenRouter.ProviderRoutingListRef) {
            self.entry = entry
            self.list = list
            self.code = .typeNotSupported
        }

        private init(code: OpenRouter.ProviderRoutingProblem.TypeNotSupported.Code, entry: OpenRouter.ProviderRoutingProblem.TypeNotSupported.Entry, list: OpenRouter.ProviderRoutingListRef) {
            self.code = code
            self.entry = entry
            self.list = list
        }
    }
}

extension OpenRouter.ProviderRoutingProblem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelNotFound: Hashable, Sendable, JSON.Coded {
        public let code: OpenRouter.ProviderRoutingProblem.ModelNotFound.Code
        public var list: OpenRouter.ProviderRoutingListRef

        public init(list: OpenRouter.ProviderRoutingListRef) {
            self.list = list
            self.code = .modelNotFound
        }

        private init(code: OpenRouter.ProviderRoutingProblem.ModelNotFound.Code, list: OpenRouter.ProviderRoutingListRef) {
            self.code = code
            self.list = list
        }
    }
}

extension OpenRouter.ProviderRoutingProblem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelNotServed: Hashable, Sendable, JSON.Coded {
        public let code: OpenRouter.ProviderRoutingProblem.ModelNotServed.Code
        public var list: OpenRouter.ProviderRoutingProblem.ModelNotServed.List
        public var model: String

        public init(list: OpenRouter.ProviderRoutingProblem.ModelNotServed.List, model: String) {
            self.list = list
            self.model = model
            self.code = .modelNotServed
        }

        private init(code: OpenRouter.ProviderRoutingProblem.ModelNotServed.Code, list: OpenRouter.ProviderRoutingProblem.ModelNotServed.List, model: String) {
            self.code = code
            self.list = list
            self.model = model
        }
    }
}

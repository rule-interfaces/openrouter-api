public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShellCallOutputContent: Hashable, Sendable, JSON.Coded {
        public var outcome: OpenRouter.ShellCallOutputContent.Outcome
        public var stderr: String
        public var stdout: String
        @Rest
        public var additional: [String: JSON]

        public init(outcome: OpenRouter.ShellCallOutputContent.Outcome, stderr: String, stdout: String, additional: [String: JSON] = [:]) {
            self.outcome = outcome
            self.stderr = stderr
            self.stdout = stdout
            self.additional = additional
        }
    }
}

extension OpenRouter.ShellCallOutputContent.Outcome.Exit.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ShellCallOutputContent.Outcome.Exit {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exit
    }
}

extension OpenRouter.ShellCallOutputContent.Outcome.Timeout.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ShellCallOutputContent.Outcome.Timeout {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case timeout
    }
}

extension OpenRouter.ShellCallOutputContent.Outcome {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("exit") { return .exit(try OpenRouter.ShellCallOutputContent.Outcome.Exit.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("timeout") { return .timeout(try OpenRouter.ShellCallOutputContent.Outcome.Timeout.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .exit(let value): try OpenRouter.ShellCallOutputContent.Outcome.Exit.coder.json(value)
                case .timeout(let value): try OpenRouter.ShellCallOutputContent.Outcome.Timeout.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ShellCallOutputContent.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Exit: Hashable, Sendable, JSON.Coded {
        public var exitCode: Int64
        public let type: OpenRouter.ShellCallOutputContent.Outcome.Exit.TypeValue
        @Rest
        public var additional: [String: JSON]

        public init(exitCode: Int64, additional: [String: JSON] = [:]) {
            self.exitCode = exitCode
            self.additional = additional
            self.type = .exit
        }

        private init(exitCode: Int64, type: OpenRouter.ShellCallOutputContent.Outcome.Exit.TypeValue, additional: [String: JSON]) {
            self.exitCode = exitCode
            self.type = type
            self.additional = additional
        }
    }
}

extension OpenRouter.ShellCallOutputContent.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timeout: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ShellCallOutputContent.Outcome.Timeout.TypeValue
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.type = .timeout
        }

        private init(type: OpenRouter.ShellCallOutputContent.Outcome.Timeout.TypeValue, additional: [String: JSON]) {
            self.type = type
            self.additional = additional
        }
    }
}

extension OpenRouter.ShellCallOutputContent {
    public enum Outcome: Hashable, Sendable, JSON.Coded {
        indirect case exit(OpenRouter.ShellCallOutputContent.Outcome.Exit)
        indirect case timeout(OpenRouter.ShellCallOutputContent.Outcome.Timeout)
        case other(JSON)
    }
}

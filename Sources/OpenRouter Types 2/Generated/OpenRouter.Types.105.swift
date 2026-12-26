public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputAdvisorServerToolItem: Hashable, Sendable, JSON.Coded {
        public var status: OpenRouter.OutputAdvisorServerToolItem.Status
        public let type: OpenRouter.OutputAdvisorServerToolItem.TypeValue
        public var advice: String?
        public var error: String?
        public var id: String?
        public var instanceName: String?
        public var model: String?
        public var prompt: String?

        public init(
            status: OpenRouter.OutputAdvisorServerToolItem.Status,
            advice: String? = nil,
            error: String? = nil,
            id: String? = nil,
            instanceName: String? = nil,
            model: String? = nil,
            prompt: String? = nil
        ) {
            self.status = status
            self.advice = advice
            self.error = error
            self.id = id
            self.instanceName = instanceName
            self.model = model
            self.prompt = prompt
            self.type = .openrouterAdvisor
        }

        private init(
            status: OpenRouter.OutputAdvisorServerToolItem.Status,
            type: OpenRouter.OutputAdvisorServerToolItem.TypeValue,
            advice: String?,
            error: String?,
            id: String?,
            instanceName: String?,
            model: String?,
            prompt: String?
        ) {
            self.status = status
            self.type = type
            self.advice = advice
            self.error = error
            self.id = id
            self.instanceName = instanceName
            self.model = model
            self.prompt = prompt
        }
    }
}

extension OpenRouter.OutputAdvisorServerToolItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OutputAdvisorServerToolItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputAdvisorServerToolItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case failed
        case other(String)
    }
}

extension OpenRouter.OutputAdvisorServerToolItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterAdvisor = "openrouter:advisor"
    }
}

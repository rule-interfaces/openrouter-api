public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputFusionServerToolItem: Hashable, Sendable, JSON.Coded {
        public var status: OpenRouter.OutputFusionServerToolItem.Status
        public let type: OpenRouter.OutputFusionServerToolItem.TypeValue
        public var analysis: OpenRouter.FusionAnalysisResult?
        public var error: String?
        public var failedModels: [OpenRouter.OutputFusionServerToolItem.FailedModels]?
        public var failureReason: String?
        public var id: String?
        public var responses: [OpenRouter.OutputFusionServerToolItem.Responses]?
        public var sources: [OpenRouter.FusionSource]?

        public init(
            status: OpenRouter.OutputFusionServerToolItem.Status,
            analysis: OpenRouter.FusionAnalysisResult? = nil,
            error: String? = nil,
            failedModels: [OpenRouter.OutputFusionServerToolItem.FailedModels]? = nil,
            failureReason: String? = nil,
            id: String? = nil,
            responses: [OpenRouter.OutputFusionServerToolItem.Responses]? = nil,
            sources: [OpenRouter.FusionSource]? = nil
        ) {
            self.status = status
            self.analysis = analysis
            self.error = error
            self.failedModels = failedModels
            self.failureReason = failureReason
            self.id = id
            self.responses = responses
            self.sources = sources
            self.type = .openrouterFusion
        }

        private init(
            status: OpenRouter.OutputFusionServerToolItem.Status,
            type: OpenRouter.OutputFusionServerToolItem.TypeValue,
            analysis: OpenRouter.FusionAnalysisResult?,
            error: String?,
            failedModels: [OpenRouter.OutputFusionServerToolItem.FailedModels]?,
            failureReason: String?,
            id: String?,
            responses: [OpenRouter.OutputFusionServerToolItem.Responses]?,
            sources: [OpenRouter.FusionSource]?
        ) {
            self.status = status
            self.type = type
            self.analysis = analysis
            self.error = error
            self.failedModels = failedModels
            self.failureReason = failureReason
            self.id = id
            self.responses = responses
            self.sources = sources
        }
    }
}

extension OpenRouter.OutputFusionServerToolItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OutputFusionServerToolItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputFusionServerToolItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FailedModels: Hashable, Sendable, JSON.Coded {
        public var error: String
        public var model: String
        public var statusCode: Int64?

        public init(error: String, model: String, statusCode: Int64? = nil) {
            self.error = error
            self.model = model
            self.statusCode = statusCode
        }
    }
}

extension OpenRouter.OutputFusionServerToolItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Responses: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var content: String?

        public init(model: String, content: String? = nil) {
            self.model = model
            self.content = content
        }
    }
}

extension OpenRouter.OutputFusionServerToolItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.OutputFusionServerToolItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterFusion = "openrouter:fusion"
    }
}

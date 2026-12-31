import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputBrowserUseServerToolItem: Hashable, Sendable, JSON.Coded {
        public var status: OpenRouter.OutputBrowserUseServerToolItem.Status
        public let type: OpenRouter.OutputBrowserUseServerToolItem.TypeValue
        public var action: String?
        public var id: String?
        @Named("screenshotB64")
        public var screenshotB64: String?

        public init(status: OpenRouter.OutputBrowserUseServerToolItem.Status, action: String? = nil, id: String? = nil, screenshotB64: String? = nil) {
            self.status = status
            self.action = action
            self.id = id
            self.screenshotB64 = screenshotB64
            self.type = .openrouterBrowserUse
        }

        private init(status: OpenRouter.OutputBrowserUseServerToolItem.Status, type: OpenRouter.OutputBrowserUseServerToolItem.TypeValue, action: String?, id: String?, screenshotB64: String?) {
            self.status = status
            self.type = type
            self.action = action
            self.id = id
            self.screenshotB64 = screenshotB64
        }
    }
}

extension OpenRouter.OutputBrowserUseServerToolItem.Status {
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

extension OpenRouter.OutputBrowserUseServerToolItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputBrowserUseServerToolItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.OutputBrowserUseServerToolItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterBrowserUse = "openrouter:browser_use"
    }
}

public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerUseServerTool: Hashable, Sendable, JSON.Coded {
        public var displayHeight: Int64
        public var displayWidth: Int64
        public var environment: OpenRouter.ComputerUseServerTool.Environment
        public let type: OpenRouter.ComputerUseServerTool.TypeValue

        public init(displayHeight: Int64, displayWidth: Int64, environment: OpenRouter.ComputerUseServerTool.Environment) {
            self.displayHeight = displayHeight
            self.displayWidth = displayWidth
            self.environment = environment
            self.type = .computerUsePreview
        }

        private init(displayHeight: Int64, displayWidth: Int64, environment: OpenRouter.ComputerUseServerTool.Environment, type: OpenRouter.ComputerUseServerTool.TypeValue) {
            self.displayHeight = displayHeight
            self.displayWidth = displayWidth
            self.environment = environment
            self.type = type
        }
    }
}

extension OpenRouter.ComputerUseServerTool.Environment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "windows": .windows
            case "mac": .mac
            case "linux": .linux
            case "ubuntu": .ubuntu
            case "browser": .browser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .windows: "windows"
        case .mac: "mac"
        case .linux: "linux"
        case .ubuntu: "ubuntu"
        case .browser: "browser"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ComputerUseServerTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ComputerUseServerTool {
    public enum Environment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows
        case mac
        case linux
        case ubuntu
        case browser
        case other(String)
    }
}

extension OpenRouter.ComputerUseServerTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerUsePreview = "computer_use_preview"
    }
}

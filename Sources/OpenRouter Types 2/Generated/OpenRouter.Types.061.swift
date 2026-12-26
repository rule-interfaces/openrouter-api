public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionCostItem: Hashable, Sendable, JSON.Coded {
        public var appName: String
        public var appSlug: String
        public var medianSessionCostUsd: Double
        public var modelPermaslug: String
        public var turnRange: OpenRouter.SessionCostItem.TurnRange

        public init(appName: String, appSlug: String, medianSessionCostUsd: Double, modelPermaslug: String, turnRange: OpenRouter.SessionCostItem.TurnRange) {
            self.appName = appName
            self.appSlug = appSlug
            self.medianSessionCostUsd = medianSessionCostUsd
            self.modelPermaslug = modelPermaslug
            self.turnRange = turnRange
        }
    }
}

extension OpenRouter.SessionCostItem.TurnRange {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1-turn": ._1Turn
            case "2-9-turns": ._29Turns
            case "10-49-turns": ._1049Turns
            case "50-plus-turns": ._50PlusTurns
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1Turn: "1-turn"
        case ._29Turns: "2-9-turns"
        case ._1049Turns: "10-49-turns"
        case ._50PlusTurns: "50-plus-turns"
        case .other(let value): value
        }
    }
}

extension OpenRouter.SessionCostItem {
    public enum TurnRange: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1Turn
        case _29Turns
        case _1049Turns
        case _50PlusTurns
        case other(String)
    }
}

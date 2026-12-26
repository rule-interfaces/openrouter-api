public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionCostMeta: Hashable, Sendable, JSON.Coded {
        public var asOf: String
        public let version: OpenRouter.SessionCostMeta.Version
        public var windowDays: Int64?
        public var windowEndDate: String?

        public init(asOf: String, windowDays: Int64? = nil, windowEndDate: String? = nil) {
            self.asOf = asOf
            self.windowDays = windowDays
            self.windowEndDate = windowEndDate
            self.version = .v1
        }

        private init(asOf: String, version: OpenRouter.SessionCostMeta.Version, windowDays: Int64?, windowEndDate: String?) {
            self.asOf = asOf
            self.version = version
            self.windowDays = windowDays
            self.windowEndDate = windowEndDate
        }
    }
}

extension OpenRouter.SessionCostMeta.Version {
    public var description: String { rawValue }
}

extension OpenRouter.SessionCostMeta {
    public enum Version: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v1
    }
}

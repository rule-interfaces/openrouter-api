public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchDeletionTargets: Hashable, Sendable, JSON.Coded {
        public let openrouter: OpenRouter.BatchDeletionTargets.Openrouter
        public var upstream: OpenRouter.BatchDeletionTargets.Upstream?

        public init(upstream: OpenRouter.BatchDeletionTargets.Upstream? = nil) {
            self.upstream = upstream
            self.openrouter = .deleted
        }

        private init(openrouter: OpenRouter.BatchDeletionTargets.Openrouter, upstream: OpenRouter.BatchDeletionTargets.Upstream?) {
            self.openrouter = openrouter
            self.upstream = upstream
        }
    }
}

extension OpenRouter.BatchDeletionTargets.Openrouter {
    public var description: String { rawValue }
}

extension OpenRouter.BatchDeletionTargets.Upstream.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deleted": .deleted
            case "unsupported": .unsupported
            case "not_applicable": .notApplicable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deleted: "deleted"
        case .unsupported: "unsupported"
        case .notApplicable: "not_applicable"
        case .other(let value): value
        }
    }
}

extension OpenRouter.BatchDeletionTargets.Upstream {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deleted
        case unsupported
        case notApplicable
        case other(String)
    }
}

extension OpenRouter.BatchDeletionTargets {
    public enum Openrouter: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleted
    }
}

extension OpenRouter.BatchDeletionTargets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upstream: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var status: OpenRouter.BatchDeletionTargets.Upstream.Status

        public init(provider: String, status: OpenRouter.BatchDeletionTargets.Upstream.Status) {
            self.provider = provider
            self.status = status
        }
    }
}

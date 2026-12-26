public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultEffectiveSecret: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var scope: OpenRouter.VaultEffectiveSecret.Scope
        public var fingerprint: String?
        public var hosts: [String]?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, name: String, scope: OpenRouter.VaultEffectiveSecret.Scope, fingerprint: String? = nil, hosts: [String]? = nil) {
            self.createdAt = createdAt
            self.name = name
            self.scope = scope
            self.fingerprint = fingerprint
            self.hosts = hosts
        }
    }
}

extension OpenRouter.VaultEffectiveSecret.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "intern": .intern
            case "attached": .attached
            case "workspace": .workspace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .intern: "intern"
        case .attached: "attached"
        case .workspace: "workspace"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VaultEffectiveSecret {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case intern
        case attached
        case workspace
        case other(String)
    }
}

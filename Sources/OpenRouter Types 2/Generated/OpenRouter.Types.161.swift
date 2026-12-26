public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultSecret: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var fingerprint: String?
        public var hosts: [String]?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, name: String, fingerprint: String? = nil, hosts: [String]? = nil) {
            self.createdAt = createdAt
            self.name = name
            self.fingerprint = fingerprint
            self.hosts = hosts
        }
    }
}

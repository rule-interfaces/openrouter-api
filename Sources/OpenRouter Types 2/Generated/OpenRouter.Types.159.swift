public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimSyncJob: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: OpenRouter.ScimSyncJob.Status
        public var deletedGroups: Int64?
        public var errorMessage: String?
        public var finishedAt: String?
        public var startedAt: String?
        public var syncedGroups: Int64?

        public init(
            createdAt: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: OpenRouter.ScimSyncJob.Status,
            deletedGroups: Int64? = nil,
            errorMessage: String? = nil,
            finishedAt: String? = nil,
            startedAt: String? = nil,
            syncedGroups: Int64? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.status = status
            self.deletedGroups = deletedGroups
            self.errorMessage = errorMessage
            self.finishedAt = finishedAt
            self.startedAt = startedAt
            self.syncedGroups = syncedGroups
        }
    }
}

extension OpenRouter.ScimSyncJob.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "running": .running
            case "succeeded": .succeeded
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .running: "running"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ScimSyncJob {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case running
        case succeeded
        case failed
        case other(String)
    }
}

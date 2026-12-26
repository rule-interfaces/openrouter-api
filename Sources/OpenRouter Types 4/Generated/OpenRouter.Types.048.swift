public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum AlignmentCallRecord: Hashable, Sendable, JSON.Coded {
        indirect case alignmentAllowedCallRecord(OpenRouter.AlignmentAllowedCallRecord)
        indirect case alignmentBlockedCallRecord(OpenRouter.AlignmentBlockedCallRecord)
        indirect case alignmentUnavailableCallRecord(OpenRouter.AlignmentUnavailableCallRecord)
        case other(JSON)
    }
}

extension OpenRouter.AlignmentCallRecord {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["outcome"] == .string("allowed") { return .alignmentAllowedCallRecord(try OpenRouter.AlignmentAllowedCallRecord.coder.parse(json: json)) }
                if json.isObject && json["outcome"] == .string("blocked") { return .alignmentBlockedCallRecord(try OpenRouter.AlignmentBlockedCallRecord.coder.parse(json: json)) }
                if json.isObject && json["outcome"] == .string("unavailable") { return .alignmentUnavailableCallRecord(try OpenRouter.AlignmentUnavailableCallRecord.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .alignmentAllowedCallRecord(let value): try OpenRouter.AlignmentAllowedCallRecord.coder.json(value)
                case .alignmentBlockedCallRecord(let value): try OpenRouter.AlignmentBlockedCallRecord.coder.json(value)
                case .alignmentUnavailableCallRecord(let value): try OpenRouter.AlignmentUnavailableCallRecord.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

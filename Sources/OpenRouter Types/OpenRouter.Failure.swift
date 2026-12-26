public import IETF_RFC_9110
public import OpenRouter_Types_1

extension OpenRouter {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, code: Swift.Int?, reason: Swift.String?)
        case unreachable
        case unreadable
    }
}

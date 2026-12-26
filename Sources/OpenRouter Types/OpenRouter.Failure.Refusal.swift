import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON
public import OpenRouter_Types_1

extension OpenRouter.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension OpenRouter.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = OpenRouter.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> OpenRouter.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: OpenRouter.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try OpenRouter.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, code: explanation?.error?.code.map(Swift.Int.init(_:)), reason: explanation?.error?.message)
    }

    public func serialize(_ output: OpenRouter.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || reason != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try OpenRouter.Failure.Explanation.coder.serialize(OpenRouter.Failure.Explanation(error: .init(code: code.map(Swift.Int64.init(_:)), message: reason)), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension OpenRouter.Failure.Refusal: Swift.Equatable {}
extension OpenRouter.Failure.Refusal: Swift.Hashable {}

import OpenRouter
import OpenRouter_Test_Support
import Testing

@Suite struct `OpenRouter.API.Laws Tests` {}

extension `OpenRouter.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: OpenRouter.API.Call = .credits(.get(.init()))
        let api = OpenRouter.API(sending: { request in
            guard request.target.reference == "/api/v1/credits" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: [Byte](utf8: #"{"data":{"total_credits":100.5,"total_usage":25.75}}"#))
        })

        #expect(try OpenRouter.API.router.request(for: call).target.reference == "/api/v1/credits")
        #expect(try OpenRouter.API.Laws.reads(call))
        #expect(try await OpenRouter.Path(api).credits.get().data.totalCredits == 100.5)
    }
}

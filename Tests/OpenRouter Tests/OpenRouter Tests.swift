#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import OpenRouter
    import OpenRouter_HTTP_Client
    import Synchronization
    import Testing

    @Suite struct `OpenRouter Tests` {}

    extension `OpenRouter Tests` {
        private static func sent(application: OpenRouter.Application) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                let reply = #"{"choices":[],"created":1677652288,"id":"chatcmpl-123","model":"openai/gpt-4","object":"chat.completion"}"#
                return HTTP.Router.Response(status: .ok, headers: [], content: reply.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try OpenRouter.client(at: OpenRouter.origin(), key: "key", application: application, over: network)
            _ = try await OpenRouter.Path(OpenRouter.API(over: client)).chat.completions.create(
                .init(),
                .init(messages: [.chatUserMessage(.init(content: .text("Hi")))], model: "openai/gpt-4")
            )
            return try #require(asked.withLock { $0.first })
        }

        @Test
        func `the client sends a whole request to OpenRouter, with the key and the application`() async throws {
            let request = try await Self.sent(application: .init(referer: "https://app.example", title: "App", categories: "cli-agent"))

            #expect(request.method == .post)
            #expect(request.target.reference == "https://openrouter.ai/api/v1/chat/completions")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer key"])
            #expect(request.headers[OpenRouter.Application.referer].map(\.text) == ["https://app.example"])
            #expect(request.headers[OpenRouter.Application.title].map(\.text) == ["App"])
            #expect(request.headers[OpenRouter.Application.categories].map(\.text) == ["cli-agent"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"messages":[{"content":"Hi","role":"user"}],"model":"openai/gpt-4","stream":false}"#
            )
        }

        @Test
        func `without an application only the key is sent`() async throws {
            let request = try await Self.sent(application: .init())

            #expect(request.headers[OpenRouter.Application.referer].isEmpty)
            #expect(request.headers[OpenRouter.Application.title].isEmpty)
            #expect(request.headers[OpenRouter.Application.categories].isEmpty)
        }
    }
#endif

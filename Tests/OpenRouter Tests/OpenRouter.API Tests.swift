import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import HTTP_Router_Stream
import IETF_RFC_9110
import JSON
import OpenRouter
import OpenRouter_Test_Support
import Testing

@Suite struct `OpenRouter.API Tests` {}

extension `OpenRouter.API Tests` {
    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func members(_ json: JSON) -> [Swift.String: JSON] {
        Dictionary(uniqueKeysWithValues: (json.object ?? []).map { ($0.key, $0.value) })
    }

    static func answering(
        _ status: IETF.RFC.`9110`.Status,
        _ body: Swift.String,
        type: Swift.String = "application/json"
    ) -> OpenRouter.Path {
        OpenRouter.Path(
            OpenRouter.API(sending: { _ in
                var response = HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
                response.headers.append(IETF.RFC.`9110`.Field(name: .contentType, value: .init(unchecked: type)))
                return response
            })
        )
    }

    static let question = OpenRouterContracts1.Chat.Completions.Request.Create(
        messages: [.chatUserMessage(.init(content: .text("What is the capital of France?")))],
        model: "openai/gpt-4"
    )

    @Test
    func `the example of a chat request is read and written back`() throws {
        let example =
            #"{"max_tokens":150,"messages":[{"content":"You are a helpful assistant.","role":"system"},{"content":"What is the capital of France?","role":"user"}],"model":"openai/gpt-4","temperature":0.7}"#
        let request = try OpenRouter.API.Chat.Completions.Request.Create.coder.parse(json: Self.json(example))

        #expect(request.model == "openai/gpt-4")
        #expect(request.messages.count == 2)
        #expect(try Self.members(OpenRouter.API.Chat.Completions.Request.Create.coder.json(request)) == Self.members(Self.json(example)))
    }

    @Test
    func `the example of a chat reply is read and written back`() throws {
        let example =
            #"{"choices":[{"finish_reason":"stop","index":0,"message":{"content":"The capital of France is Paris.","role":"assistant"}}],"created":1677652288,"id":"chatcmpl-123","model":"openai/gpt-4","object":"chat.completion","system_fingerprint":"fp_44709d6fcb","usage":{"completion_tokens":15,"prompt_tokens":10,"total_tokens":25}}"#
        let reply = try OpenRouter.ChatResult.coder.parse(json: Self.json(example))

        #expect(reply.id == "chatcmpl-123")
        #expect(reply.usage?.totalTokens == 25)
        #expect(
            try OpenRouter.ChatResult.coder.json(reply).serialize()
                == #"{"choices":[{"index":0,"message":{"role":"assistant","content":"The capital of France is Paris."},"finish_reason":"stop"}],"created":1677652288,"id":"chatcmpl-123","model":"openai/gpt-4","object":"chat.completion","system_fingerprint":"fp_44709d6fcb","usage":{"completion_tokens":15,"prompt_tokens":10,"total_tokens":25}}"#
        )
    }

    @Test
    func `a chat reply streams until its closing word`() async throws {
        let chunk =
            #"{"choices":[{"delta":{"content":"Hello","role":"assistant"},"finish_reason":null,"index":0}],"created":1677652288,"id":"chatcmpl-123","model":"openai/gpt-4","object":"chat.completion.chunk"}"#
        let router = Self.answering(.ok, "data: \(chunk)\n\ndata: [DONE]\n\n", type: "text/event-stream")
        var texts: [Swift.String] = []
        for try await part in try await router.chat.completions.createStream(messages: Self.question.messages, model: "openai/gpt-4") {
            texts.append(part.choices.first?.delta.content ?? "")
        }

        #expect(texts == ["Hello"])
    }

    @Test
    func `a chat stream that stops before its closing word is cut`() async throws {
        let chunk =
            #"{"choices":[],"created":1677652288,"id":"chatcmpl-123","model":"openai/gpt-4","object":"chat.completion.chunk"}"#
        let router = Self.answering(.ok, "data: \(chunk)\n\n", type: "text/event-stream")

        await #expect(throws: OpenRouter.Failure.unreachable) {
            for try await _ in try await router.chat.completions.createStream(messages: Self.question.messages, model: "openai/gpt-4") {}
        }
    }

    @Test
    func `a message stream ends at message_stop`() async throws {
        let body = """
            event: ping
            data: {"type":"ping"}

            event: message_stop
            data: {"type":"message_stop"}


            """
        let router = Self.answering(.ok, body, type: "text/event-stream")
        var names: [Swift.String] = []
        for try await part in try await router.messages.createStream(model: "anthropic/claude-sonnet-4", messages: []) {
            names.append(part.event)
        }

        #expect(names == ["ping", "message_stop"])
    }

    @Test
    func `a speech stream ends at speech.audio.done`() async throws {
        let body = #"data: {"type":"speech.audio.delta","audio":"aGk="}"# + "\n\n" + #"data: {"type":"speech.audio.done","media_type":"audio/mpeg"}"# + "\n\n"
        let router = Self.answering(.ok, body, type: "text/event-stream")
        var parts = 0
        for try await _ in try await router.audio.speech.createStream(input: .text("hi"), model: "openai/tts-1", voice: "alloy") {
            parts += 1
        }

        #expect(parts == 2)
    }

    @Test(arguments: [
        "/api/v1/credits/purchases/setup",
        "/api/v1/credits/purchases/SKILL.md",
        "/api/v1/files/usage",
        "/api/v1/models/count",
        "/api/v1/models/user",
        "/api/v1/routing/shadow-rules/targets?workspace_id=550e8400-e29b-41d4-a716-446655440000",
        "/api/v1/guardrails/assignments/keys",
    ])
    func `calls with similar addresses are each read back`(reference: Swift.String) throws {
        let request = HTTP.Router.Request(method: .get, target: try .init(reference))
        let call = try OpenRouter.API.router.call(for: request)

        #expect(try OpenRouter.API.router.request(for: call).target.reference == reference)
    }

    @Test
    func `a refusal gives OpenRouter's code and words`() async {
        let router = Self.answering(.unauthorized, #"{"error":{"code":401,"message":"Missing Authentication header"}}"#)

        await #expect(throws: OpenRouter.Failure.refused(.unauthorized, code: 401, reason: "Missing Authentication header")) {
            _ = try await router.credits.get()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = OpenRouter.Failure.refused(.badRequest, code: 400, reason: "Invalid request parameters")
        var response = HTTP.Router.Response(status: .ok)
        try OpenRouter.Failure.refusal.serialize(failure, into: &response)

        #expect(try OpenRouter.Failure.refusal.parse(&response) == failure)
    }
}

import OpenRouter
import Testing

@Suite struct `OpenRouter.Key Tests` {}

extension `OpenRouter.Key Tests` {
    @Test
    func `a key read from text is that text, and describes itself as it`() {
        let text: Swift.String = "secret"
        let key = OpenRouter.Key(text)

        #expect(key == OpenRouter.Key(rawValue: text))
        #expect(key.description == text)
    }
}

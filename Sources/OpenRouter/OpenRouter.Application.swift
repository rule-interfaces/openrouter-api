public import IETF_RFC_9110
public import OpenRouter_Types

extension OpenRouter {
    @frozen public struct Application: Hashable, Sendable {
        public var referer: Swift.String?
        public var title: Swift.String?
        public var categories: Swift.String?

        public init(referer: Swift.String? = nil, title: Swift.String? = nil, categories: Swift.String? = nil) {
            self.referer = referer
            self.title = title
            self.categories = categories
        }
    }
}

extension OpenRouter.Application {
    public static var referer: IETF.RFC.`9110`.Field.Name { .init(unchecked: "HTTP-Referer") }

    public static var title: IETF.RFC.`9110`.Field.Name { .init(unchecked: "X-OpenRouter-Title") }

    public static var categories: IETF.RFC.`9110`.Field.Name { .init(unchecked: "X-OpenRouter-Categories") }
}

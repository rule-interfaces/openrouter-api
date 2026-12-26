#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110
    public import OpenRouter

    extension OpenRouter {
        public static func origin() throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://openrouter.ai")
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            key: OpenRouter.Key,
            application: OpenRouter.Application = .init(),
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: key.description)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            var named = client.origin(origin)
            let fields: [(IETF.RFC.`9110`.Field.Name, Swift.String?)] = [
                (OpenRouter.Application.referer, application.referer),
                (OpenRouter.Application.title, application.title),
                (OpenRouter.Application.categories, application.categories),
            ]
            for case (let name, let value?) in fields {
                named = named.header(IETF.RFC.`9110`.Field(name: name, value: try .init(value)))
            }
            return try named.bearer(bearer)
        }
    }
#endif

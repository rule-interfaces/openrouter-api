public import OpenRouter

extension OpenRouter.API {
    public enum Laws {}
}

extension OpenRouter.API.Laws {
    public static func reads(_ call: OpenRouter.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: OpenRouter.API.router)
    }
}

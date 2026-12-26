public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouterContracts1.Audio.Speech {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            func list() async throws(OpenRouter.Failure) -> OpenRouter.SpeechModelsListResponse
            func get(author: String, slug: String) async throws(OpenRouter.Failure) -> OpenRouter.SpeechModelResponse
        }
    }
}

extension OpenRouterContracts1.Audio.Speech.Models: HTTP.Interface {}

extension OpenRouterContracts1.Audio.Speech.Models.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/audio/speech/models"
    }
}

extension OpenRouterContracts1.Audio.Speech.Models.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/audio/speech/models"
        \.author
        \.slug
    }
}

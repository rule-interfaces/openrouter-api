public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audio: Audio.Interface, Sendable {
        public protocol Interface {
            var speech: OpenRouterContracts1.Audio.Speech { get }
            var transcriptions: OpenRouterContracts1.Audio.Transcriptions { get }
        }
    }
}

extension OpenRouterContracts1.Audio: HTTP.Interface {}

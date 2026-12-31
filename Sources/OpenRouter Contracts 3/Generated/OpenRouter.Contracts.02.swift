public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts3.Presets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var completions: OpenRouterContracts3.Presets.Chat.Completions { get }
        }
    }
}

extension OpenRouterContracts3.Presets.Chat: HTTP.Interface {}

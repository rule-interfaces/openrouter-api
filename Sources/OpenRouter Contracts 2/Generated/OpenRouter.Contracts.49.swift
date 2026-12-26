public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts2.Presets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var completions: OpenRouterContracts2.Presets.Chat.Completions { get }
        }
    }
}

extension OpenRouterContracts2.Presets.Chat: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var completions: OpenRouterContracts1.Chat.Completions { get }
        }
    }
}

extension OpenRouterContracts1.Chat: HTTP.Interface {}

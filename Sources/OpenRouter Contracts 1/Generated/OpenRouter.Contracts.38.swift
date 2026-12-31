public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            var appRankings: OpenRouterContracts1.Datasets.AppRankings { get }
            var rankingsDaily: OpenRouterContracts1.Datasets.RankingsDaily { get }
            var sessionCost: OpenRouterContracts1.Datasets.SessionCost { get }
        }
    }
}

extension OpenRouterContracts1.Datasets: HTTP.Interface {}

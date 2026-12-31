#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import OpenRouter_Contracts_4
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OpenRouterContracts4.Workspaces.Members.Add.Create.route", expected: 3) { Benchmark.consume(OpenRouterContracts4.Workspaces.Members.Add.Create.route) }
            Self.record("OpenRouterContracts4.Workspaces.Members.Remove.Create.route", expected: 3) { Benchmark.consume(OpenRouterContracts4.Workspaces.Members.Remove.Create.route) }
            Self.record("OpenRouterContracts4.Workspaces.Members.List.route", expected: 3) { Benchmark.consume(OpenRouterContracts4.Workspaces.Members.List.route) }
            Self.record("OpenRouterContracts4.Workspaces.Budgets.List.route", expected: 3) { Benchmark.consume(OpenRouterContracts4.Workspaces.Budgets.List.route) }
            Self.record("OpenRouterContracts4.Workspaces.Budgets.Get.route", expected: 3) { Benchmark.consume(OpenRouterContracts4.Workspaces.Budgets.Get.route) }
            Self.record("OpenRouterContracts4.Workspaces.Budgets.Replace.route", expected: 3) { Benchmark.consume(OpenRouterContracts4.Workspaces.Budgets.Replace.route) }
            Self.record("OpenRouterContracts4.Workspaces.Budgets.Delete.route", expected: 3) { Benchmark.consume(OpenRouterContracts4.Workspaces.Budgets.Delete.route) }
            Self.record("OpenRouterContracts4.Workspaces.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts4.Workspaces.List.route) }
            Self.record("OpenRouterContracts4.Workspaces.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts4.Workspaces.Create.route) }
            Self.record("OpenRouterContracts4.Workspaces.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts4.Workspaces.Get.route) }
            Self.record("OpenRouterContracts4.Workspaces.Update.route", expected: 2) { Benchmark.consume(OpenRouterContracts4.Workspaces.Update.route) }
            Self.record("OpenRouterContracts4.Workspaces.Delete.route", expected: 2) { Benchmark.consume(OpenRouterContracts4.Workspaces.Delete.route) }
        }
    }
#endif

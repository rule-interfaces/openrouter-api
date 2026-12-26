#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import OpenRouter_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OpenRouterContracts3.PrivateEndpoints.List.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.PrivateEndpoints.List.route) }
            Self.record("OpenRouterContracts3.PrivateEndpoints.Create.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.PrivateEndpoints.Create.route) }
            Self.record("OpenRouterContracts3.PrivateEndpoints.Get.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.PrivateEndpoints.Get.route) }
            Self.record("OpenRouterContracts3.PrivateEndpoints.Update.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.PrivateEndpoints.Update.route) }
            Self.record("OpenRouterContracts3.PrivateEndpoints.Delete.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.PrivateEndpoints.Delete.route) }
            Self.record("OpenRouterContracts3.PrivateEndpoints.Activate.route", expected: 4) { Benchmark.consume(OpenRouterContracts3.PrivateEndpoints.Activate.route) }
            Self.record("OpenRouterContracts3.PrivateEndpoints.Disable.route", expected: 4) { Benchmark.consume(OpenRouterContracts3.PrivateEndpoints.Disable.route) }
            Self.record("OpenRouterContracts3.PrivateEndpoints.Enable.route", expected: 4) { Benchmark.consume(OpenRouterContracts3.PrivateEndpoints.Enable.route) }
            Self.record("OpenRouterContracts3.PrivateEndpoints.Validate.route", expected: 4) { Benchmark.consume(OpenRouterContracts3.PrivateEndpoints.Validate.route) }
            Self.record("OpenRouterContracts3.PrivateProviders.List.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.PrivateProviders.List.route) }
            Self.record("OpenRouterContracts3.PrivateProviders.Create.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.PrivateProviders.Create.route) }
            Self.record("OpenRouterContracts3.PrivateProviders.Get.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.PrivateProviders.Get.route) }
            Self.record("OpenRouterContracts3.PrivateProviders.Update.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.PrivateProviders.Update.route) }
            Self.record("OpenRouterContracts3.PrivateProviders.Delete.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.PrivateProviders.Delete.route) }
            Self.record("OpenRouterContracts3.Providers.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Providers.List.route) }
            Self.record("OpenRouterContracts3.Rerank.Models.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Rerank.Models.List.route) }
            Self.record("OpenRouterContracts3.Rerank.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Rerank.Create.route) }
            Self.record("OpenRouterContracts3.Responses.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Responses.Create.route) }
            Self.record("OpenRouterContracts3.Responses.CreateStream.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Responses.CreateStream.route) }
            Self.record("OpenRouterContracts3.Routing.ProviderConfigs.List.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Routing.ProviderConfigs.List.route) }
            Self.record("OpenRouterContracts3.Routing.ProviderConfigs.Get.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Routing.ProviderConfigs.Get.route) }
            Self.record("OpenRouterContracts3.Routing.ProviderConfigs.Update.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Routing.ProviderConfigs.Update.route) }
            Self.record("OpenRouterContracts3.Routing.ProviderConfigs.Delete.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Routing.ProviderConfigs.Delete.route) }
            Self.record("OpenRouterContracts3.Routing.ShadowRules.Targets.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Routing.ShadowRules.Targets.List.route) }
            Self.record("OpenRouterContracts3.Routing.ShadowRules.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Routing.ShadowRules.List.route) }
            Self.record("OpenRouterContracts3.Routing.ShadowRules.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Routing.ShadowRules.Create.route) }
            Self.record("OpenRouterContracts3.Routing.ShadowRules.Get.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Routing.ShadowRules.Get.route) }
            Self.record("OpenRouterContracts3.Routing.ShadowRules.Update.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Routing.ShadowRules.Update.route) }
            Self.record("OpenRouterContracts3.Routing.ShadowRules.Delete.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Routing.ShadowRules.Delete.route) }
            Self.record("OpenRouterContracts3.Scim.GroupMappings.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Scim.GroupMappings.List.route) }
            Self.record("OpenRouterContracts3.Scim.GroupMappings.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Scim.GroupMappings.Create.route) }
            Self.record("OpenRouterContracts3.Scim.GroupMappings.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Scim.GroupMappings.Get.route) }
            Self.record("OpenRouterContracts3.Scim.GroupMappings.Update.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Scim.GroupMappings.Update.route) }
            Self.record("OpenRouterContracts3.Scim.GroupMappings.Delete.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Scim.GroupMappings.Delete.route) }
            Self.record("OpenRouterContracts3.Scim.Groups.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Scim.Groups.List.route) }
            Self.record("OpenRouterContracts3.Scim.OrganizationRoleMappings.List.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Scim.OrganizationRoleMappings.List.route) }
            Self.record("OpenRouterContracts3.Scim.OrganizationRoleMappings.Create.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Scim.OrganizationRoleMappings.Create.route) }
            Self.record("OpenRouterContracts3.Scim.OrganizationRoleMappings.Delete.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Scim.OrganizationRoleMappings.Delete.route) }
            Self.record("OpenRouterContracts3.Scim.SyncJobs.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Scim.SyncJobs.Create.route) }
            Self.record("OpenRouterContracts3.Scim.SyncJobs.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Scim.SyncJobs.Get.route) }
            Self.record("OpenRouterContracts3.Systemone.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Systemone.Create.route) }
            Self.record("OpenRouterContracts3.Tools.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Tools.List.route) }
            Self.record("OpenRouterContracts3.Tools.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Tools.Get.route) }
            Self.record("OpenRouterContracts3.Vault.Interns.Connections.List.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Vault.Interns.Connections.List.route) }
            Self.record("OpenRouterContracts3.Vault.Interns.EffectiveSecrets.List.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Vault.Interns.EffectiveSecrets.List.route) }
            Self.record("OpenRouterContracts3.Vault.Interns.Secrets.Copy.Create.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Vault.Interns.Secrets.Copy.Create.route) }
            Self.record("OpenRouterContracts3.Vault.Interns.Secrets.List.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Vault.Interns.Secrets.List.route) }
            Self.record("OpenRouterContracts3.Vault.Interns.Secrets.Replace.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Vault.Interns.Secrets.Replace.route) }
            Self.record("OpenRouterContracts3.Vault.Interns.Secrets.Delete.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Vault.Interns.Secrets.Delete.route) }
            Self.record("OpenRouterContracts3.Vault.Secrets.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Vault.Secrets.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("OpenRouterContracts3.Vault.Secrets.Replace.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Vault.Secrets.Replace.route) }
            Self.record("OpenRouterContracts3.Vault.Secrets.Delete.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Vault.Secrets.Delete.route) }
            Self.record("OpenRouterContracts3.Videos.Content.Get.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Videos.Content.Get.route) }
            Self.record("OpenRouterContracts3.Videos.Models.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Videos.Models.List.route) }
            Self.record("OpenRouterContracts3.Videos.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Videos.Create.route) }
            Self.record("OpenRouterContracts3.Videos.Get.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Videos.Get.route) }
            Self.record("OpenRouterContracts3.Workspaces.Members.Add.Create.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Workspaces.Members.Add.Create.route) }
            Self.record("OpenRouterContracts3.Workspaces.Members.Remove.Create.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Workspaces.Members.Remove.Create.route) }
            Self.record("OpenRouterContracts3.Workspaces.Members.List.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Workspaces.Members.List.route) }
            Self.record("OpenRouterContracts3.Workspaces.Budgets.List.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Workspaces.Budgets.List.route) }
            Self.record("OpenRouterContracts3.Workspaces.Budgets.Get.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Workspaces.Budgets.Get.route) }
            Self.record("OpenRouterContracts3.Workspaces.Budgets.Replace.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Workspaces.Budgets.Replace.route) }
            Self.record("OpenRouterContracts3.Workspaces.Budgets.Delete.route", expected: 3) { Benchmark.consume(OpenRouterContracts3.Workspaces.Budgets.Delete.route) }
            Self.record("OpenRouterContracts3.Workspaces.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Workspaces.List.route) }
            Self.record("OpenRouterContracts3.Workspaces.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Workspaces.Create.route) }
            Self.record("OpenRouterContracts3.Workspaces.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Workspaces.Get.route) }
            Self.record("OpenRouterContracts3.Workspaces.Update.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Workspaces.Update.route) }
            Self.record("OpenRouterContracts3.Workspaces.Delete.route", expected: 2) { Benchmark.consume(OpenRouterContracts3.Workspaces.Delete.route) }
        }
    }
#endif

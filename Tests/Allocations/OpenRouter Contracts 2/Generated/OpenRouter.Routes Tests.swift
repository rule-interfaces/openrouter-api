#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import OpenRouter_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OpenRouterContracts2.Endpoints.Zdr.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Endpoints.Zdr.List.route) }
            Self.record("OpenRouterContracts2.ExternalUsers.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.ExternalUsers.List.route) }
            Self.record("OpenRouterContracts2.ExternalUsers.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.ExternalUsers.Create.route) }
            Self.record("OpenRouterContracts2.ExternalUsers.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.ExternalUsers.Get.route) }
            Self.record("OpenRouterContracts2.ExternalUsers.Update.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.ExternalUsers.Update.route) }
            Self.record("OpenRouterContracts2.ExternalUsers.Delete.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.ExternalUsers.Delete.route) }
            Self.record("OpenRouterContracts2.Feedback.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Feedback.Create.route) }
            Self.record("OpenRouterContracts2.Files.Content.Get.route", expected: 3) { Benchmark.consume(OpenRouterContracts2.Files.Content.Get.route) }
            Self.record("OpenRouterContracts2.Files.Usage.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Files.Usage.Get.route) }
            Self.record("OpenRouterContracts2.Files.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Files.List.route) }
            Self.record("OpenRouterContracts2.Files.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Files.Create.route) }
            Self.record("OpenRouterContracts2.Files.Get.route", expected: 3) { Benchmark.consume(OpenRouterContracts2.Files.Get.route) }
            Self.record("OpenRouterContracts2.Files.Delete.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Files.Delete.route) }
            Self.record("OpenRouterContracts2.Generation.Content.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Generation.Content.Get.route) }
            Self.record("OpenRouterContracts2.Generation.Feedback.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Generation.Feedback.Create.route) }
            Self.record("OpenRouterContracts2.Generation.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Generation.Get.route) }
            Self.record("OpenRouterContracts2.Guardrails.Assignments.Keys.Remove.Create.route", expected: 3) {
                Benchmark.consume(OpenRouterContracts2.Guardrails.Assignments.Keys.Remove.Create.route)
            }
            Self.record("OpenRouterContracts2.Guardrails.Assignments.Keys.ListId.route", expected: 3) { Benchmark.consume(OpenRouterContracts2.Guardrails.Assignments.Keys.ListId.route) }
            Self.record("OpenRouterContracts2.Guardrails.Assignments.Keys.Create.route", expected: 3) { Benchmark.consume(OpenRouterContracts2.Guardrails.Assignments.Keys.Create.route) }
            Self.record("OpenRouterContracts2.Guardrails.Assignments.Keys.ListQuery.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Assignments.Keys.ListQuery.route) }
            Self.record("OpenRouterContracts2.Guardrails.Assignments.Members.Remove.Create.route", expected: 3) {
                Benchmark.consume(OpenRouterContracts2.Guardrails.Assignments.Members.Remove.Create.route)
            }
            Self.record("OpenRouterContracts2.Guardrails.Assignments.Members.ListId.route", expected: 3) { Benchmark.consume(OpenRouterContracts2.Guardrails.Assignments.Members.ListId.route) }
            Self.record("OpenRouterContracts2.Guardrails.Assignments.Members.Create.route", expected: 3) { Benchmark.consume(OpenRouterContracts2.Guardrails.Assignments.Members.Create.route) }
            Self.record("OpenRouterContracts2.Guardrails.Assignments.Members.ListQuery.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Assignments.Members.ListQuery.route) }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Account.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Account.List.route) }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Account.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Account.Create.route) }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Account.Replace.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Account.Replace.route) }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Account.Delete.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Account.Delete.route) }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Assignments.ApiKeys.Get.route", expected: 2) {
                Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Assignments.ApiKeys.Get.route)
            }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Assignments.ApiKeys.Replace.route", expected: 2) {
                Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Assignments.ApiKeys.Replace.route)
            }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Get.route", expected: 2) {
                Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Get.route)
            }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Replace.route", expected: 2) {
                Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Replace.route)
            }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.OptOuts.List.route", expected: 3) {
                Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.OptOuts.List.route)
            }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.OptOuts.Delete.route", expected: 3) {
                Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.OptOuts.Delete.route)
            }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.List.route", expected: 2) {
                Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.List.route)
            }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.Get.route", expected: 2) {
                Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.Get.route)
            }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.Update.route", expected: 2) {
                Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.Update.route)
            }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Budget.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Budget.List.route) }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Budget.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Budget.Create.route) }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Budget.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Budget.Get.route) }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Budget.Replace.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Budget.Replace.route) }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Budget.Delete.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Budget.Delete.route) }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Capacity.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Capacity.List.route) }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Capacity.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Capacity.Create.route) }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Capacity.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Capacity.Get.route) }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Capacity.Replace.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Capacity.Replace.route) }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Capacity.Delete.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Capacity.Delete.route) }
            Self.record("OpenRouterContracts2.Guardrails.Policies.ModelAvailability.List.route", expected: 3) {
                Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.ModelAvailability.List.route)
            }
            Self.record("OpenRouterContracts2.Guardrails.Policies.ModelAvailability.Create.route", expected: 3) {
                Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.ModelAvailability.Create.route)
            }
            Self.record("OpenRouterContracts2.Guardrails.Policies.ModelAvailability.Get.route", expected: 3) {
                Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.ModelAvailability.Get.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("OpenRouterContracts2.Guardrails.Policies.ModelAvailability.Replace.route", expected: 3) {
                Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.ModelAvailability.Replace.route)
            }
            Self.record("OpenRouterContracts2.Guardrails.Policies.ModelAvailability.Delete.route", expected: 3) {
                Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.ModelAvailability.Delete.route)
            }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Moderation.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Moderation.List.route) }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Moderation.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Moderation.Create.route) }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Moderation.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Moderation.Get.route) }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Moderation.Replace.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Moderation.Replace.route) }
            Self.record("OpenRouterContracts2.Guardrails.Policies.Moderation.Delete.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Policies.Moderation.Delete.route) }
            Self.record("OpenRouterContracts2.Guardrails.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.List.route) }
            Self.record("OpenRouterContracts2.Guardrails.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Create.route) }
            Self.record("OpenRouterContracts2.Guardrails.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Get.route) }
            Self.record("OpenRouterContracts2.Guardrails.Update.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Update.route) }
            Self.record("OpenRouterContracts2.Guardrails.Delete.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Guardrails.Delete.route) }
            Self.record("OpenRouterContracts2.Images.Jobs.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Images.Jobs.Create.route) }
            Self.record("OpenRouterContracts2.Images.Jobs.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Images.Jobs.Get.route) }
            Self.record("OpenRouterContracts2.Images.Models.Endpoints.List.route", expected: 3) { Benchmark.consume(OpenRouterContracts2.Images.Models.Endpoints.List.route) }
            Self.record("OpenRouterContracts2.Images.Models.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Images.Models.List.route) }
            Self.record("OpenRouterContracts2.Images.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Images.Create.route) }
            Self.record("OpenRouterContracts2.Images.CreateStream.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Images.CreateStream.route) }
            Self.record("OpenRouterContracts2.Key.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Key.Get.route) }
            Self.record("OpenRouterContracts2.Keys.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Keys.List.route) }
            Self.record("OpenRouterContracts2.Keys.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Keys.Create.route) }
            Self.record("OpenRouterContracts2.Keys.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Keys.Get.route) }
            Self.record("OpenRouterContracts2.Keys.Update.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Keys.Update.route) }
            Self.record("OpenRouterContracts2.Keys.Delete.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Keys.Delete.route) }
            Self.record("OpenRouterContracts2.Messages.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Messages.Create.route) }
            Self.record("OpenRouterContracts2.Messages.CreateStream.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Messages.CreateStream.route) }
            Self.record("OpenRouterContracts2.ModelDetails.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.ModelDetails.Get.route) }
            Self.record("OpenRouterContracts2.Models.Endpoints.List.route", expected: 3) { Benchmark.consume(OpenRouterContracts2.Models.Endpoints.List.route) }
            Self.record("OpenRouterContracts2.Models.Count.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Models.Count.Get.route) }
            Self.record("OpenRouterContracts2.Models.User.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Models.User.List.route) }
            Self.record("OpenRouterContracts2.Models.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Models.List.route) }
            Self.record("OpenRouterContracts2.Oauth.Jwks.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Oauth.Jwks.Get.route) }
            Self.record("OpenRouterContracts2.Oauth.Token.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Oauth.Token.Create.route) }
            Self.record("OpenRouterContracts2.Observability.Destinations.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Observability.Destinations.List.route) }
            Self.record("OpenRouterContracts2.Observability.Destinations.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Observability.Destinations.Create.route) }
            Self.record("OpenRouterContracts2.Observability.Destinations.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Observability.Destinations.Get.route) }
            Self.record("OpenRouterContracts2.Observability.Destinations.Update.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Observability.Destinations.Update.route) }
            Self.record("OpenRouterContracts2.Observability.Destinations.Delete.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Observability.Destinations.Delete.route) }
            Self.record("OpenRouterContracts2.Organization.Members.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Organization.Members.List.route) }
            Self.record("OpenRouterContracts2.Organization.Settings.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Organization.Settings.Get.route) }
            Self.record("OpenRouterContracts2.Organization.Settings.Update.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Organization.Settings.Update.route) }
            Self.record("OpenRouterContracts2.Presets.Chat.Completions.Create.route", expected: 3) { Benchmark.consume(OpenRouterContracts2.Presets.Chat.Completions.Create.route) }
            Self.record("OpenRouterContracts2.Presets.Versions.List.route", expected: 3) { Benchmark.consume(OpenRouterContracts2.Presets.Versions.List.route) }
            Self.record("OpenRouterContracts2.Presets.Versions.Get.route", expected: 3) { Benchmark.consume(OpenRouterContracts2.Presets.Versions.Get.route) }
            Self.record("OpenRouterContracts2.Presets.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Presets.List.route) }
            Self.record("OpenRouterContracts2.Presets.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Presets.Get.route) }
            Self.record("OpenRouterContracts2.Presets.Delete.route", expected: 2) { Benchmark.consume(OpenRouterContracts2.Presets.Delete.route) }
            Self.record("OpenRouterContracts2.Presets.CreateFromMessages.route", expected: 3) { Benchmark.consume(OpenRouterContracts2.Presets.CreateFromMessages.route) }
            Self.record("OpenRouterContracts2.Presets.CreateFromResponses.route", expected: 3) { Benchmark.consume(OpenRouterContracts2.Presets.CreateFromResponses.route) }
            Self.record("OpenRouterContracts2.Presets.Restore.route", expected: 3) { Benchmark.consume(OpenRouterContracts2.Presets.Restore.route) }
        }
    }
#endif

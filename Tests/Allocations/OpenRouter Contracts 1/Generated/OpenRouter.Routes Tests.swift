#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import OpenRouter_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OpenRouterContracts1.Activity.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Activity.Get.route) }
            Self.record("OpenRouterContracts1.Analytics.Meta.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Analytics.Meta.Get.route) }
            Self.record("OpenRouterContracts1.Analytics.Query.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Analytics.Query.Create.route) }
            Self.record("OpenRouterContracts1.ApiKeyTags.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.ApiKeyTags.List.route) }
            Self.record("OpenRouterContracts1.ApiKeyTags.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.ApiKeyTags.Create.route) }
            Self.record("OpenRouterContracts1.ApiKeyTags.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.ApiKeyTags.Get.route) }
            Self.record("OpenRouterContracts1.ApiKeyTags.Update.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.ApiKeyTags.Update.route) }
            Self.record("OpenRouterContracts1.ApiKeyTags.Delete.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.ApiKeyTags.Delete.route) }
            Self.record("OpenRouterContracts1.Api.Alpha.Decisions.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Api.Alpha.Decisions.Create.route) }
            Self.record("OpenRouterContracts1.Api.Alpha.Extractions.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Api.Alpha.Extractions.Create.route) }
            Self.record("OpenRouterContracts1.Audio.Speech.Jobs.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Audio.Speech.Jobs.Create.route) }
            Self.record("OpenRouterContracts1.Audio.Speech.Jobs.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Audio.Speech.Jobs.Get.route) }
            Self.record("OpenRouterContracts1.Audio.Speech.Models.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Audio.Speech.Models.List.route) }
            Self.record("OpenRouterContracts1.Audio.Speech.Models.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Audio.Speech.Models.Get.route) }
            Self.record("OpenRouterContracts1.Audio.Speech.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Audio.Speech.Create.route) }
            Self.record("OpenRouterContracts1.Audio.Speech.CreateStream.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Audio.Speech.CreateStream.route) }
            Self.record("OpenRouterContracts1.Audio.Transcriptions.Models.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Audio.Transcriptions.Models.List.route) }
            Self.record("OpenRouterContracts1.Audio.Transcriptions.Models.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Audio.Transcriptions.Models.Get.route) }
            Self.record("OpenRouterContracts1.Audio.Transcriptions.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Audio.Transcriptions.Create.route) }
            Self.record("OpenRouterContracts1.Audio.Transcriptions.CreateMultipart.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Audio.Transcriptions.CreateMultipart.route) }
            Self.record("OpenRouterContracts1.Auth.Keys.Code.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Auth.Keys.Code.Create.route) }
            Self.record("OpenRouterContracts1.Auth.Keys.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Auth.Keys.Create.route) }
            Self.record("OpenRouterContracts1.Batches.Results.List.route", expected: 3) { Benchmark.consume(OpenRouterContracts1.Batches.Results.List.route) }
            Self.record("OpenRouterContracts1.Batches.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Batches.List.route) }
            Self.record("OpenRouterContracts1.Batches.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Batches.Create.route) }
            Self.record("OpenRouterContracts1.Batches.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Batches.Get.route) }
            Self.record("OpenRouterContracts1.Batches.Delete.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Batches.Delete.route) }
            Self.record("OpenRouterContracts1.Batches.Cancel.route", expected: 3) { Benchmark.consume(OpenRouterContracts1.Batches.Cancel.route) }
            Self.record("OpenRouterContracts1.Benchmarks.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Benchmarks.Get.route) }
            Self.record("OpenRouterContracts1.Byok.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Byok.List.route) }
            Self.record("OpenRouterContracts1.Byok.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Byok.Create.route) }
            Self.record("OpenRouterContracts1.Byok.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Byok.Get.route) }
            Self.record("OpenRouterContracts1.Byok.Update.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Byok.Update.route) }
            Self.record("OpenRouterContracts1.Byok.Delete.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Byok.Delete.route) }
            Self.record("OpenRouterContracts1.Chat.Completions.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Chat.Completions.Create.route) }
            Self.record("OpenRouterContracts1.Chat.Completions.CreateStream.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Chat.Completions.CreateStream.route) }
            Self.record("OpenRouterContracts1.Classifications.Task.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Classifications.Task.Get.route) }
            Self.record("OpenRouterContracts1.Containers.Files.Content.Get.route", expected: 4) { Benchmark.consume(OpenRouterContracts1.Containers.Files.Content.Get.route) }
            Self.record("OpenRouterContracts1.Containers.Files.List.route", expected: 3) { Benchmark.consume(OpenRouterContracts1.Containers.Files.List.route) }
            Self.record("OpenRouterContracts1.Containers.Files.Get.route", expected: 3) { Benchmark.consume(OpenRouterContracts1.Containers.Files.Get.route) }
            Self.record("OpenRouterContracts1.Containers.Files.Promote.route", expected: 4) { Benchmark.consume(OpenRouterContracts1.Containers.Files.Promote.route) }
            Self.record("OpenRouterContracts1.Credits.Coinbase.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Credits.Coinbase.Create.route) }
            Self.record("OpenRouterContracts1.Credits.Purchases.Setup.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Credits.Purchases.Setup.Get.route) }
            Self.record("OpenRouterContracts1.Credits.Purchases.Skill.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Credits.Purchases.Skill.Get.route) }
            Self.record("OpenRouterContracts1.Credits.Purchases.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Credits.Purchases.Get.route) }
            Self.record("OpenRouterContracts1.Credits.Purchases.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Credits.Purchases.Create.route) }
            Self.record("OpenRouterContracts1.Credits.Purchases.GetId.route", expected: 3) { Benchmark.consume(OpenRouterContracts1.Credits.Purchases.GetId.route) }
            Self.record("OpenRouterContracts1.Credits.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Credits.Get.route) }
            Self.record("OpenRouterContracts1.Datasets.AppRankings.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Datasets.AppRankings.Get.route) }
            Self.record("OpenRouterContracts1.Datasets.RankingsDaily.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Datasets.RankingsDaily.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("OpenRouterContracts1.Datasets.SessionCost.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Datasets.SessionCost.Get.route) }
            Self.record("OpenRouterContracts1.Decisions.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Decisions.Create.route) }
            Self.record("OpenRouterContracts1.Embeddings.Models.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Embeddings.Models.List.route) }
            Self.record("OpenRouterContracts1.Embeddings.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Embeddings.Create.route) }
            Self.record("OpenRouterContracts1.Endpoints.Zdr.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Endpoints.Zdr.List.route) }
            Self.record("OpenRouterContracts1.ExternalUsers.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.ExternalUsers.List.route) }
            Self.record("OpenRouterContracts1.ExternalUsers.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.ExternalUsers.Create.route) }
            Self.record("OpenRouterContracts1.ExternalUsers.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.ExternalUsers.Get.route) }
            Self.record("OpenRouterContracts1.ExternalUsers.Update.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.ExternalUsers.Update.route) }
            Self.record("OpenRouterContracts1.ExternalUsers.Delete.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.ExternalUsers.Delete.route) }
            Self.record("OpenRouterContracts1.Feedback.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Feedback.Create.route) }
            Self.record("OpenRouterContracts1.Files.Content.Get.route", expected: 3) { Benchmark.consume(OpenRouterContracts1.Files.Content.Get.route) }
            Self.record("OpenRouterContracts1.Files.Usage.Get.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Files.Usage.Get.route) }
            Self.record("OpenRouterContracts1.Files.List.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Files.List.route) }
            Self.record("OpenRouterContracts1.Files.Create.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Files.Create.route) }
            Self.record("OpenRouterContracts1.Files.Get.route", expected: 3) { Benchmark.consume(OpenRouterContracts1.Files.Get.route) }
            Self.record("OpenRouterContracts1.Files.Delete.route", expected: 2) { Benchmark.consume(OpenRouterContracts1.Files.Delete.route) }
        }
    }
#endif

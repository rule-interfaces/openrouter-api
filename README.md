# openrouter-api

An unofficial interface for the OpenRouter API. Not affiliated with OpenRouter.

The API of OpenRouter, written from its own OpenAPI description: contracts, types, calls and streamed replies.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/openrouter-api", branch: "main")`
- `.product(name: "OpenRouter", package: "openrouter-api")`
- `.product(name: "OpenRouter HTTP Client", package: "openrouter-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "OpenRouter Test Support", package: "openrouter-api")`

## Products

- `OpenRouter` (library)
- `OpenRouter HTTP Client` (library)
- `OpenRouter Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `OpenRouterContracts1.Activity`

- `get(_:)`: `GET /`

### `OpenRouterContracts1.Analytics.Meta`

- `get()`: `GET /`

### `OpenRouterContracts1.Analytics.Query`

- `create(_:)`: `POST /`

### `OpenRouterContracts1.Api.Alpha.Decisions`

- `create(_:)`: `POST /`

### `OpenRouterContracts1.Api.Alpha.Extractions`

- `create(_:)`: `POST /`

### `OpenRouterContracts1.ApiKeyTags`

- `list()`: `GET /`
- `create(_:)`: `POST /`
- `get(key:)`: `GET /`
- `update(key:_:)`: `PATCH /`
- `delete(key:)`: `DELETE /`

### `OpenRouterContracts1.Audio.Speech`

- `createStream(_:)`: `POST /`
- `create(_:)`: `POST /`

### `OpenRouterContracts1.Audio.Speech.Jobs`

- `create(_:_:)`: `POST /`
- `get(jobId:)`: `GET /`

### `OpenRouterContracts1.Audio.Speech.Models`

- `list()`: `GET /`
- `get(author:slug:)`: `GET /`

### `OpenRouterContracts1.Audio.Transcriptions`

- `create(_:)`: `POST /`

### `OpenRouterContracts1.Audio.Transcriptions.Models`

- `list()`: `GET /`
- `get(author:slug:)`: `GET /`

### `OpenRouterContracts1.Auth.Keys`

- `create(_:)`: `POST /`

### `OpenRouterContracts1.Auth.Keys.Code`

- `create(_:)`: `POST /`

### `OpenRouterContracts1.Batches`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(id:)`: `GET /`
- `delete(id:)`: `DELETE /`
- `cancel(id:)`: `POST /`

### `OpenRouterContracts1.Batches.Results`

- `list(id:_:)`: `GET /`

### `OpenRouterContracts1.Benchmarks`

- `get(_:)`: `GET /`

### `OpenRouterContracts1.Byok`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(id:)`: `GET /`
- `update(id:_:)`: `PATCH /`
- `delete(id:)`: `DELETE /`

### `OpenRouterContracts1.Chat.Completions`

- `createStream(_:_:)`: `POST /`
- `create(_:_:)`: `POST /`

### `OpenRouterContracts1.Classifications.Task`

- `get(_:)`: `GET /`

### `OpenRouterContracts1.Containers.Files`

- `list(containerId:_:)`: `GET /`
- `get(containerId:fileId:)`: `GET /`
- `promote(containerId:fileId:)`: `POST /`

### `OpenRouterContracts1.Containers.Files.Content`

- `get(containerId:fileId:)`: `GET /`

### `OpenRouterContracts1.Credits`

- `get()`: `GET /`

### `OpenRouterContracts1.Credits.Coinbase`

- `create()`: `POST /`

### `OpenRouterContracts1.Credits.Purchases`

- `get()`: `GET /`
- `create(_:_:)`: `POST /`
- `get(id:)`: `GET /`

### `OpenRouterContracts1.Credits.Purchases.Setup`

- `get()`: `GET /`

### `OpenRouterContracts1.Credits.Purchases.Skill`

- `get()`: `GET /`

### `OpenRouterContracts1.Datasets.AppRankings`

- `get(_:)`: `GET /`

### `OpenRouterContracts1.Datasets.RankingsDaily`

- `get(_:)`: `GET /`

### `OpenRouterContracts1.Datasets.SessionCost`

- `get(_:)`: `GET /`

### `OpenRouterContracts1.Decisions`

- `create(_:)`: `POST /`

### `OpenRouterContracts1.Embeddings`

- `create(_:)`: `POST /`

### `OpenRouterContracts1.Embeddings.Models`

- `list(_:)`: `GET /`

### `OpenRouterContracts2.Endpoints.Zdr`

- `list()`: `GET /`

### `OpenRouterContracts2.ExternalUsers`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(user:)`: `GET /`
- `update(user:_:)`: `PATCH /`
- `delete(user:)`: `DELETE /`

### `OpenRouterContracts2.Feedback`

- `create(_:)`: `POST /`

### `OpenRouterContracts2.Files`

- `list(_:)`: `GET /`
- `create(_:_:)`: `POST /`
- `get(fileId:_:)`: `GET /`
- `delete(fileId:_:)`: `DELETE /`

### `OpenRouterContracts2.Files.Content`

- `get(fileId:_:)`: `GET /`

### `OpenRouterContracts2.Files.Usage`

- `get(_:)`: `GET /`

### `OpenRouterContracts2.Generation`

- `get(_:)`: `GET /`

### `OpenRouterContracts2.Generation.Content`

- `get(_:)`: `GET /`

### `OpenRouterContracts2.Generation.Feedback`

- `create(_:)`: `POST /`

### `OpenRouterContracts2.Guardrails`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(id:)`: `GET /`
- `update(id:_:)`: `PATCH /`
- `delete(id:)`: `DELETE /`

### `OpenRouterContracts2.Guardrails.Assignments.Keys`

- `list(id:_:)`
- `create(id:_:)`: `POST /`
- `list(_:)`

### `OpenRouterContracts2.Guardrails.Assignments.Keys.Remove`

- `create(id:_:)`: `POST /`

### `OpenRouterContracts2.Guardrails.Assignments.Members`

- `list(id:_:)`
- `create(id:_:)`: `POST /`
- `list(_:)`

### `OpenRouterContracts2.Guardrails.Assignments.Members.Remove`

- `create(id:_:)`: `POST /`

### `OpenRouterContracts2.Guardrails.Policies.Account`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `replace(id:_:)`: `PUT /`
- `delete(id:)`: `DELETE /`

### `OpenRouterContracts2.Guardrails.Policies.Assignments.ApiKeys`

- `get(hash:_:)`: `GET /`
- `replace(hash:_:)`: `PUT /`

### `OpenRouterContracts2.Guardrails.Policies.Assignments.Members`

- `get(memberId:_:)`: `GET /`
- `replace(memberId:_:)`: `PUT /`

### `OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups`

- `list()`: `GET /`
- `get(mappingId:)`: `GET /`
- `update(mappingId:_:)`: `PATCH /`

### `OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.OptOuts`

- `list(mappingId:)`: `GET /`
- `delete(mappingId:_:)`: `DELETE /`

### `OpenRouterContracts2.Guardrails.Policies.Budget`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(id:_:)`: `GET /`
- `replace(id:_:)`: `PUT /`
- `delete(id:_:)`: `DELETE /`

### `OpenRouterContracts2.Guardrails.Policies.Capacity`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(id:_:)`: `GET /`
- `replace(id:_:)`: `PUT /`
- `delete(id:_:)`: `DELETE /`

### `OpenRouterContracts2.Guardrails.Policies.ModelAvailability`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(id:_:)`: `GET /`
- `replace(id:_:)`: `PUT /`
- `delete(id:_:)`: `DELETE /`

### `OpenRouterContracts2.Guardrails.Policies.Moderation`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(id:_:)`: `GET /`
- `replace(id:_:)`: `PUT /`
- `delete(id:_:)`: `DELETE /`

### `OpenRouterContracts2.Images`

- `createStream(_:)`: `POST /`
- `create(_:)`: `POST /`

### `OpenRouterContracts2.Images.Jobs`

- `create(_:_:)`: `POST /`
- `get(jobId:)`: `GET /`

### `OpenRouterContracts2.Images.Models`

- `list()`: `GET /`

### `OpenRouterContracts2.Images.Models.Endpoints`

- `list(author:slug:)`: `GET /`

### `OpenRouterContracts2.Key`

- `get()`: `GET /`

### `OpenRouterContracts2.Keys`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(hash:)`: `GET /`
- `update(hash:_:)`: `PATCH /`
- `delete(hash:)`: `DELETE /`

### `OpenRouterContracts2.Messages`

- `createStream(_:_:)`: `POST /`
- `create(_:_:)`: `POST /`

### `OpenRouterContracts2.ModelDetails`

- `get(author:slug:)`: `GET /`

### `OpenRouterContracts2.Models`

- `list(_:)`: `GET /`

### `OpenRouterContracts2.Models.Count`

- `get(_:)`: `GET /`

### `OpenRouterContracts2.Models.Endpoints`

- `list(author:slug:)`: `GET /`

### `OpenRouterContracts2.Models.User`

- `list(_:)`: `GET /`

### `OpenRouterContracts2.Oauth.Jwks`

- `get()`: `GET /`

### `OpenRouterContracts2.Oauth.Token`

- `create(_:)`: `POST /`

### `OpenRouterContracts2.Observability.Destinations`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(id:)`: `GET /`
- `update(id:_:)`: `PATCH /`
- `delete(id:)`: `DELETE /`

### `OpenRouterContracts2.Organization.Members`

- `list(_:)`: `GET /`

### `OpenRouterContracts2.Organization.Settings`

- `get()`: `GET /`
- `update(_:)`: `PATCH /`

### `OpenRouterContracts2.Presets`

- `list(_:)`: `GET /`
- `get(slug:_:)`: `GET /`
- `delete(slug:_:)`: `DELETE /`
- `createFromMessages(slug:_:_:)`: `POST /`
- `createFromResponses(slug:_:_:)`: `POST /`
- `restore(slug:_:)`: `POST /`

### `OpenRouterContracts2.Presets.Chat.Completions`

- `create(slug:_:_:)`: `POST /`

### `OpenRouterContracts2.Presets.Versions`

- `list(slug:_:)`: `GET /`
- `get(slug:version:_:)`: `GET /`

### `OpenRouterContracts3.PrivateEndpoints`

- `list()`: `GET /`
- `create(_:_:)`: `POST /`
- `get(id:)`: `GET /`
- `update(id:_:)`: `PATCH /`
- `delete(id:_:)`: `DELETE /`
- `activate(id:)`: `POST /`
- `disable(id:)`: `POST /`
- `enable(id:)`: `POST /`
- `validate(id:_:)`: `POST /`

### `OpenRouterContracts3.PrivateProviders`

- `list()`: `GET /`
- `create(_:)`: `POST /`
- `get(slug:)`: `GET /`
- `update(slug:_:)`: `PATCH /`
- `delete(slug:)`: `DELETE /`

### `OpenRouterContracts3.Providers`

- `list()`: `GET /`

### `OpenRouterContracts3.Rerank`

- `create(_:)`: `POST /`

### `OpenRouterContracts3.Rerank.Models`

- `list(_:)`: `GET /`

### `OpenRouterContracts3.Responses`

- `createStream(_:_:)`: `POST /`
- `create(_:_:)`: `POST /`

### `OpenRouterContracts3.Routing.ProviderConfigs`

- `list()`: `GET /`
- `get(workspaceId:)`: `GET /`
- `update(workspaceId:_:)`: `PATCH /`
- `delete(workspaceId:_:)`: `DELETE /`

### `OpenRouterContracts3.Routing.ShadowRules`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(id:)`: `GET /`
- `update(id:_:)`: `PATCH /`
- `delete(id:)`: `DELETE /`

### `OpenRouterContracts3.Routing.ShadowRules.Targets`

- `list(_:)`: `GET /`

### `OpenRouterContracts3.Scim.GroupMappings`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(id:)`: `GET /`
- `update(id:_:)`: `PATCH /`
- `delete(id:_:)`: `DELETE /`

### `OpenRouterContracts3.Scim.Groups`

- `list(_:)`: `GET /`

### `OpenRouterContracts3.Scim.OrganizationRoleMappings`

- `list()`: `GET /`
- `create(_:)`: `POST /`
- `delete(id:)`: `DELETE /`

### `OpenRouterContracts3.Scim.SyncJobs`

- `create()`: `POST /`
- `get(id:)`: `GET /`

### `OpenRouterContracts3.Systemone`

- `create(_:)`: `POST /`

### `OpenRouterContracts3.Tools`

- `list(_:)`: `GET /`
- `get(name:)`: `GET /`

### `OpenRouterContracts3.Vault.Interns.Connections`

- `list(internId:)`: `GET /`

### `OpenRouterContracts3.Vault.Interns.EffectiveSecrets`

- `list(internId:_:)`: `GET /`

### `OpenRouterContracts3.Vault.Interns.Secrets`

- `list(internId:_:)`: `GET /`
- `replace(internId:name:_:)`: `PUT /`
- `delete(internId:name:)`: `DELETE /`

### `OpenRouterContracts3.Vault.Interns.Secrets.Copy`

- `create(internId:_:)`: `POST /`

### `OpenRouterContracts3.Vault.Secrets`

- `list(_:)`: `GET /`
- `replace(name:_:)`: `PUT /`
- `delete(name:)`: `DELETE /`

### `OpenRouterContracts3.Videos`

- `create(_:_:)`: `POST /`
- `get(jobId:)`: `GET /`

### `OpenRouterContracts3.Videos.Content`

- `get(jobId:_:)`: `GET /`

### `OpenRouterContracts3.Videos.Models`

- `list()`: `GET /`

### `OpenRouterContracts3.Workspaces`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(id:)`: `GET /`
- `update(id:_:)`: `PATCH /`
- `delete(id:_:)`: `DELETE /`

### `OpenRouterContracts3.Workspaces.Budgets`

- `list(workspaceRef:)`: `GET /`
- `get(workspaceRef:interval:)`: `GET /`
- `replace(workspaceRef:interval:_:)`: `PUT /`
- `delete(workspaceRef:interval:)`: `DELETE /`

### `OpenRouterContracts3.Workspaces.Members`

- `list(id:_:)`: `GET /`

### `OpenRouterContracts3.Workspaces.Members.Add`

- `create(id:_:)`: `POST /`

### `OpenRouterContracts3.Workspaces.Members.Remove`

- `create(id:_:)`: `POST /`

## Laws

- `OpenRouter.API.Laws.reads(_:)`

## Left out

- A streamed call for `POST /embeddings` and `POST /rerank`: the description names `text/event-stream` for them and says that they do not stream.
- The headers `HTTP-Referer`, `X-OpenRouter-Title` and `X-OpenRouter-Categories` on each call: `OpenRouter.client(at:key:application:over:)` sends them, from `OpenRouter.Application`, on every request.

## Notice

`Tests/Fixtures/openapi.yaml` is OpenRouter's own description, 216 operations, copied from [OpenRouterTeam/python-sdk](https://github.com/OpenRouterTeam/python-sdk/blob/a81eb0fe756e88c51631ebdf64975381f01e9844/.speakeasy/out.openapi.yaml). Its example API keys are replaced with the word `placeholder`; nothing else is changed. The file states the MIT License for itself; its repository is under the Apache License 2.0, in `Tests/Fixtures/LICENSE`. It keeps those licences; the licences of this package cover only what we add. This package is independent of OpenRouter, which neither makes nor endorses it.

The streamed calls end where the profile states: at `[DONE]` for chat, responses and images, at `message_stop` for messages and at `speech.audio.done` for speech. The description offers the speech stream in words alone; the corrections in `Tests/Fixtures/profile.json` give it its shape. `swift run --traits Generator "OpenRouter Generator" generate --description Tests/Fixtures/openapi.yaml` writes the code again, and `coverage` in the place of `generate` lists what is missing.

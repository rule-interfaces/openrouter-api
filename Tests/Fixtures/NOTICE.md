# Notice

`openapi.yaml` in this folder is OpenRouter's description of its API, copied from
https://github.com/OpenRouterTeam/python-sdk at commit `a81eb0fe756e88c51631ebdf64975381f01e9844` (committed
24 December 2026), where it is `.speakeasy/out.openapi.yaml`. It was copied on 26 December 2026; it was then still the
newest version there. The file states the MIT License for itself (`info.license`: MIT,
https://opensource.org/licenses/MIT). The repository it stands in is licensed under the Apache License 2.0, the text of
which is in `LICENSE`, unchanged from that commit.

One thing was changed: six example values of API keys, which GitHub refuses to hold, are the word `placeholder`. The
places are those of `placeholders` in `profile.json`. Everything else is byte-identical to the file at that commit.

## Corrections

The generator reads the description with the corrections of `profile.json`. Each follows the description's own words.

| Correction | Source |
|---|---|
| `POST /audio/speech` also answers with `text/event-stream`, one event for each frame | the description of `stream_format` and of the operation's answer 200 |
| the events of an image stream are one named schema | the schema `ImageStreamingResponse` |
| the `error` of a response is the one of `OpenResponsesErrorField` | the schemas `OpenResponsesResult` and `BaseResponsesResult`, which name two |

`x-lists` is no correction: it names the calls that give a list `list`.

The streams' ends are stated in `profile.json` under `streams`: `[DONE]` for chat, responses and images (the
description's `x-speakeasy-sse-sentinel`), `message_stop` for messages (the schema `MessagesStopEvent`), and
`speech.audio.done` for speech (the description of the operation's answer 200). Embeddings and rerank offer
`text/event-stream` with the words that they do not stream, so they have no streamed call.

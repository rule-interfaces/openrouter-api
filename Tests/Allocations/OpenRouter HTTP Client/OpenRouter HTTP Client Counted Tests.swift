#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import OpenRouter
    import OpenRouter_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Origin of OpenRouter`() {
            Self.record("OpenRouter.origin()", expected: 1) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try OpenRouter.origin())
                } catch {}
            }
        }

        @Test
        func `Client with the key`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .init(200), headers: [], content: [])
            }
            let key: OpenRouter.Key = "key"
            do throws(IETF.RFC.`3986`.Error) {
                let origin = try OpenRouter.origin()
                Self.record("OpenRouter.client(at:key:application:over:)", expected: 8) {
                    do throws(IETF.RFC.`9110`.Field.Error) {
                        Benchmark.consume(try OpenRouter.client(at: origin, key: key, over: network))
                    } catch {}
                }
            } catch {
                Issue.record(error)
            }
        }
    }
#endif

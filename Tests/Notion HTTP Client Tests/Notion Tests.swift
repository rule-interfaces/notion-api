#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Interface
    import Interface_Test_Support
    import Notion
    import Notion_HTTP_Client
    import Notion_Test_Support
    import Standard_Library_Extensions_Test_Support
    import Synchronization
    import Testing

    @Suite
    struct `Notion Tests` {}

    extension `Notion Tests` {
        static let comment = Notion.API.V1.Comments.Request.Create(
            parent: .init(pageId: "5c6a2821-6bb1-4a7e-b6e1-c50111515c3d"),
            richText: [.init(text: .init(content: "Hello world"))]
        )

        @Test(.hang)
        func `the client sends one whole request to Notion's origin, and the router reads it back`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let commented = Interface::Interface.Recording<Notion.API.V1.Comments.Request.Create>()
            let fake = Notion.API.holding(commented)
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await HTTP.answer(request, with: fake)
            }
            let notion = Notion.API(over: try Notion.client(token: "secret", over: network))

            _ = try await notion.v1.comments.create(Self.comment)

            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.notion.com/v1/comments")
            #expect(request.headers[.authorization].first?.text == "Bearer secret")
            #expect(request.headers[Notion.Version.field].first?.text == "2025-09-03")
            #expect(request.headers[.init(unchecked: "Accept")].first?.text == "application/json")
            #expect(request.headers[.contentType].first?.text == "application/json")
            #expect(
                Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"parent":{"page_id":"5c6a2821-6bb1-4a7e-b6e1-c50111515c3d"},"rich_text":[{"text":{"content":"Hello world"}}]}"#
            )
            #expect(commented.calls == [Self.comment])
        }

        @Test(.hang)
        func `a page's Markdown is asked with the version the description gives it`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return .init(status: .init(404), headers: [], content: [])
            }
            let notion = Notion.API(over: try Notion.client(token: "secret", over: network))

            await #expect(throws: Notion.Failure.self) { _ = try await notion.v1.pages.markdown.get(pageId: "a", .init()) }
            await #expect(throws: Notion.Failure.self) { _ = try await notion.v1.pages.get(pageId: "a", .init()) }

            let versions = asked.withLock { $0.map { $0.headers[Notion.Version.field].first?.text } }
            #expect(versions == ["2026-03-11", "2025-09-03"])
        }
        @Test(.hang)
        func `a network that fails and a reply that cannot be read are failures of their own`() async throws {
            let silent = HTTP.Client(send: { _ throws(HTTP.Client.Error) in throw .unreachable })
            let empty = HTTP.Client.answered { _ in .init(status: .ok, headers: [], content: []) }
            let unreached = Notion.API(over: try Notion.client(token: "secret", over: silent))
            let unread = Notion.API(over: try Notion.client(token: "secret", over: empty))

            await #expect(throws: Notion.Failure.unreachable) { _ = try await unreached.v1.pages.get(pageId: "a", .init()) }
            await #expect(throws: Notion.Failure.unreadable) { _ = try await unread.v1.pages.get(pageId: "a", .init()) }
        }

    }
#endif

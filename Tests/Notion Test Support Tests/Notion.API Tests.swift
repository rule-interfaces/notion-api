import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Interface
import Interface_Test_Support
import JSON
import Notion
import Notion_Test_Support
import Standard_Library_Extensions_Test_Support
import Testing

@Suite
struct `Notion.API Tests` {}

extension `Notion.API Tests` {
    static let comment = Notion.API.V1.Comments.Request.Create(
        parent: .init(pageId: "5c6a2821-6bb1-4a7e-b6e1-c50111515c3d"),
        richText: [.init(text: .init(content: "Hello world"))]
    )

    static let bot =
        #"{"object":"user","id":"16d84278-ab0e-484c-9bdd-b35da3bd8905","name":"pied piper","avatar_url":null,"type":"bot","bot":{"owner":{"type":"user","user":{"object":"user","id":"5389a034-eb5c-47b5-8a9e-f79c99ef166c","name":"christine makenotion","avatar_url":null,"type":"person","person":{"email":"person@example.com"}}}}}"#

    static let created =
        #"{"object":"comment","id":"b52b8ed6-e029-4707-a671-832549c09de3","parent":{"type":"page_id","page_id":"5c6a2821-6bb1-4a7e-b6e1-c50111515c3d"},"discussion_id":"f1407351-36f5-4c49-a13c-49f8ba11776d","rich_text":[{"type":"text","text":{"content":"Hello world","link":null}}]}"#

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: String) -> Notion.API {
        Notion.API(sending: { _ in HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:))) })
    }

    @Test
    func `a comment is printed as a POST of its JSON`() throws {
        let request = try Notion.API.router.request(for: .v1(.comments(.create(.init(Self.comment)))))

        #expect(request.method == .post)
        #expect(request.target.reference == "/v1/comments")
        #expect(try Notion.API.Laws.reads(.v1(.comments(.create(.init(Self.comment))))))
        #expect(
            Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                == #"{"parent":{"page_id":"5c6a2821-6bb1-4a7e-b6e1-c50111515c3d"},"rich_text":[{"text":{"content":"Hello world"}}]}"#
        )
    }

    @Test(.hang)
    func `the description's reply for the token's user reads and is written back`() async throws {
        let user = try await Self.answering(.ok, Self.bot).v1.users.me.get()

        #expect(user.name == "pied piper")
        #expect(user.bot?.owner?.user?.person?.email == "person@example.com")
        let written = try Notion.API.V1.Users.Me.Reply.Get.coder.json(user)
        #expect(try Notion.API.V1.Users.Me.Reply.Get.coder.parse(json: written) == user)
    }

    @Test(.hang)
    func `the description's reply for a new comment reads as the object it is`() async throws {
        let reply = try await Self.answering(.ok, Self.created).v1.comments.create(Self.comment)

        #expect(try JSON.coder.json(reply) == reply)
        #expect(reply.isObject)
    }

    @Test(.hang)
    func `a refusal is the status, the code and the message Notion answered`() async {
        let notion = Self.answering(.badRequest, #"{"object":"error","status":400,"code":"validation_error","message":"body failed validation"}"#)

        await #expect(throws: Notion.Failure.refused(.badRequest, code: "validation_error", reason: "body failed validation")) {
            _ = try await notion.v1.comments.create(Self.comment)
        }
    }

    @Test
    func `the children, the icon and the cover of a new page are objects`() throws {
        let page = Notion.API.V1.Pages.Request.Create(
            parent: .pageIdParentRequest(.init(pageId: .init(text: "a"))),
            properties: JSON.object([]),
            children: [JSON.object([])],
            icon: JSON.object([]),
            cover: JSON.object([])
        )
        let request = try Notion.API.router.request(for: .v1(.pages(.create(.init(page)))))
        let text = Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)

        #expect(text.contains(#""children":[{}],"icon":{},"cover":{}"#))
    }
}

extension `Notion.API Tests` {
    @Test(.hang)
    func `the root built over the served fake keeps each comment it was sent`() async throws {
        let commented = Interface::Interface.Recording<Notion.API.V1.Comments.Request.Create>()
        let notion = Notion.API(sending: Notion.API.served(.holding(commented)))

        _ = try await notion.v1.comments.create(Self.comment)

        #expect(commented.calls == [Self.comment])
    }

    @Test(.hang)
    func `a comment sent through the answer ends as the implementation called directly`() async {
        let notion = Notion.API.holding(Interface::Interface.Recording())

        #expect(await Notion.API.Laws.answers(Self.comment, as: notion))
        #expect(await Notion.API.Laws.answers(.init(parent: .init(pageId: "a"), richText: []), as: notion))
    }
}

extension `Notion.API Tests` {
    @Test(.hang)
    func `a call type is named and the call is made through the public import`() async {
        let call: Notion.API.Call = .v1(.comments(.get(.init(.init(blockId: "a")))))
        let notion = Notion.API(sending: { _ in HTTP.Router.Response(status: .unauthorized) })

        await #expect(throws: Notion.Failure.refused(.unauthorized, code: nil, reason: nil)) {
            _ = try await notion.v1.comments.get(Notion.API.V1.Comments.Request.GetQuery(blockId: "a"))
        }
        #expect(call == .v1(.comments(.get(.init(.init(blockId: "a"))))))
    }
}

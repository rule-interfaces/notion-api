import Notion
import Testing

extension Notion {
    @Suite
    struct Consumer {
        @Test(.timeLimit(.minutes(1)))
        func `a call type is named and the call is made through the public import`() async {
            let call: Notion.API.Call = .v1(.comments(.get(.init(.init(blockId: "a")))))
            let notion = Notion.API(sending: { _ in HTTP.Router.Response(status: .unauthorized) })

            await #expect(throws: Notion.Failure.refused(.unauthorized, code: nil, reason: nil)) {
                _ = try await notion.v1.comments.get(Notion.API.V1.Comments.Request.GetQuery(blockId: "a"))
            }
            #expect(call == .v1(.comments(.get(.init(.init(blockId: "a"))))))
        }
    }
}

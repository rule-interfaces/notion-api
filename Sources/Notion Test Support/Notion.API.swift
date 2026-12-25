public import Interface_Test_Support
import JSON
public import Notion

extension Notion.API {
    public static func holding(_ commented: Interface::Interface.Recording<Notion.API.V1.Comments.Request.Create>) -> Self {
        var api = Self(answering: Interface::Interface.Unimplemented.Answer<Self>(report: { _ in }))
        api.v1.comments = Notion.API.V1.Comments(
            get: { _ throws(Notion.Failure) in JSON.object([]) },
            create: { input throws(Notion.Failure) in
                guard !input.request.richText.isEmpty else { throw .refused(.badRequest, code: "validation_error", reason: nil) }
                commented.record(input.request)
                return JSON.object([])
            }
        )
        return api
    }

    public static func served(_ api: Notion.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}

extension Notion.Failure: Interface::Interface.Unimplemented.Carrier {
    public static func unimplemented(_ error: Interface::Interface.Unimplemented.Error) -> Self { .unreachable }
}

import Interface_Test_Support
public import Notion

extension Notion.API {
    public enum Laws {}
}

extension Notion.API.Laws {
    public static func reads(_ call: Notion.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Notion.API.router)
    }

    public static func answers(_ comment: Notion.API.V1.Comments.Request.Create, as implementation: Notion.API) async -> Bool {
        let client = Notion.API(sending: Notion.API.served(implementation))
        return await Interface.Laws.alike(implementation, client) { (notion: Notion.API) async throws(Notion.Failure) in
            _ = try await notion.v1.comments.create(comment)
        }
    }
}

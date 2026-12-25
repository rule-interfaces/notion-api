public import Notion

extension Notion.API {
    @frozen
    public enum Laws {}
}

extension Notion.API.Laws {
    public static func reads(_ call: Notion.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Notion.API.router)
    }

    public static func answers(_ comment: Notion.API.V1.Comments.Request.Create, as implementation: Notion.API) async -> Bool {
        let client = Notion.API(sending: Notion.API.served(implementation))
        return await refusal(of: comment, by: implementation) == refusal(of: comment, by: client)
    }

    private static func refusal(of comment: Notion.API.V1.Comments.Request.Create, by notion: Notion.API) async -> Notion.Failure? {
        do throws(Notion.Failure) {
            _ = try await notion.v1.comments.create(comment)
            return nil
        } catch {
            return error
        }
    }
}

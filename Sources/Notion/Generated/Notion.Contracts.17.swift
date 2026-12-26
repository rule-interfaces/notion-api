public import JSON
public import Notion_Types

extension Notion.Path.V1 {
    public struct Users: Sendable {
        package let contract: NotionContracts.API
    }
}

extension Notion.Path.V1 {
    public var users: Notion.Path.V1.Users { .init(contract: contract) }
}

extension Notion.Path.V1.Users {
    public func get(startCursor: String? = nil, pageSize: Int64? = nil) async throws(Notion.Failure) -> JSON {
        try await self.contract.v1.users.get(NotionContracts.API.V1.Users.Request.GetQuery(startCursor: startCursor, pageSize: pageSize))
    }
}

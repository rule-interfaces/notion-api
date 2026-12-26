public import JSON
public import Notion_Types

extension Notion.Path.V1 {
    public struct Search: Sendable {
        package let contract: NotionContracts.API
    }
}

extension Notion.Path.V1 {
    public var search: Notion.Path.V1.Search { .init(contract: contract) }
}

extension Notion.Path.V1.Search {
    public func create(
        query: String? = nil,
        sort: NotionContracts.API.V1.Search.Request.Create.Sort? = nil,
        filter: NotionContracts.API.V1.Search.Request.Create.Filter? = nil,
        startCursor: String? = nil,
        pageSize: Int32? = nil
    ) async throws(Notion.Failure) -> JSON {
        try await self.contract.v1.search.create(NotionContracts.API.V1.Search.Request.Create(query: query, sort: sort, filter: filter, startCursor: startCursor, pageSize: pageSize))
    }
}

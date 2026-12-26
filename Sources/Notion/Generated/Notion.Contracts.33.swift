public import JSON
public import Notion_Types

extension Notion.Path.V1.DataSource {
    public struct Templates: Sendable {
        package let contract: NotionContracts.API
        package let dataSourceId: String
    }
}

extension Notion.Path.V1.DataSource {
    public var templates: Notion.Path.V1.DataSource.Templates { .init(contract: contract, dataSourceId: dataSourceId) }
}

extension Notion.Path.V1.DataSource.Templates {
    public func get(startCursor: String? = nil, pageSize: Int64? = nil) async throws(Notion.Failure) -> JSON {
        try await self.contract.v1.dataSources.templates.get(
            dataSourceId: self.dataSourceId,
            NotionContracts.API.V1.DataSources.Templates.Request.GetQuery(startCursor: startCursor, pageSize: pageSize)
        )
    }
}

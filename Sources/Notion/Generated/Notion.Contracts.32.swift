public import JSON
public import Notion_Types

extension Notion.Path.V1 {
    public struct DataSource: Sendable {
        package let contract: NotionContracts.API
        package let dataSourceId: String
    }
}

extension Notion.Path.V1 {
    public func dataSource(_ dataSourceId: String) -> Notion.Path.V1.DataSource { .init(contract: contract, dataSourceId: dataSourceId) }
}

extension Notion.Path.V1.DataSource {
    public func query(_ query: NotionContracts.API.V1.DataSources.Request.Query2, _ request: NotionContracts.API.V1.DataSources.Request.Query) async throws(Notion.Failure) -> JSON {
        try await self.contract.v1.dataSources.query(dataSourceId: self.dataSourceId, query, request)
    }

    public func get() async throws(Notion.Failure) -> JSON { try await self.contract.v1.dataSources.get(dataSourceId: self.dataSourceId) }

    public func update(title: [Notion.RichTextRequest]? = nil, description: [Notion.RichTextRequest]? = nil, properties: JSON? = nil) async throws(Notion.Failure) -> JSON {
        try await self.contract.v1.dataSources.update(
            dataSourceId: self.dataSourceId,
            NotionContracts.API.V1.DataSources.Request.Update(title: title, description: description, properties: properties)
        )
    }
}

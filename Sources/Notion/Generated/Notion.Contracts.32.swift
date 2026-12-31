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
    public func query(
        filterProperties: [String]? = nil,
        filter: JSON? = nil,
        sorts: [Notion.SortObject]? = nil,
        startCursor: String? = nil,
        pageSize: Int64? = nil,
        archived: Bool? = nil,
        inTrash: Bool? = nil
    ) async throws(Notion.Failure) -> JSON {
        try await self.contract.v1.dataSources.query(
            dataSourceId: self.dataSourceId,
            NotionContracts.API.V1.DataSources.Request.Query2(filterProperties: filterProperties),
            NotionContracts.API.V1.DataSources.Request.Query(filter: filter, sorts: sorts, startCursor: startCursor, pageSize: pageSize, archived: archived, inTrash: inTrash)
        )
    }

    public func get() async throws(Notion.Failure) -> JSON { try await self.contract.v1.dataSources.get(dataSourceId: self.dataSourceId) }

    public func update(title: [Notion.RichTextRequest]? = nil, description: [Notion.RichTextRequest]? = nil, properties: JSON? = nil) async throws(Notion.Failure) -> JSON {
        try await self.contract.v1.dataSources.update(
            dataSourceId: self.dataSourceId,
            NotionContracts.API.V1.DataSources.Request.Update(title: title, description: description, properties: properties)
        )
    }
}

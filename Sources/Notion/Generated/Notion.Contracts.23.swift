public import JSON
public import Notion_Types

extension Notion.Path.V1 {
    public struct DataSources: Sendable {
        package let contract: NotionContracts.API
    }
}

extension Notion.Path.V1 {
    public var dataSources: Notion.Path.V1.DataSources { .init(contract: contract) }
}

extension Notion.Path.V1.DataSources {
    public func create(parent: Notion.PageIdParentRequest, properties: JSON, title: [Notion.RichTextRequest]? = nil) async throws(Notion.Failure) -> JSON {
        try await self.contract.v1.dataSources.create(NotionContracts.API.V1.DataSources.Request.Create(parent: parent, properties: properties, title: title))
    }
}

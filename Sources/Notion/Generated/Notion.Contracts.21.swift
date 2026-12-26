public import JSON
public import Notion_Types

extension Notion.Path.V1 {
    public struct Pages: Sendable {
        package let contract: NotionContracts.API
    }
}

extension Notion.Path.V1 {
    public var pages: Notion.Path.V1.Pages { .init(contract: contract) }
}

extension Notion.Path.V1.Pages {
    public func create(parent: Notion.ParentRequest, properties: JSON, children: [JSON]? = nil, icon: JSON? = nil, cover: JSON? = nil) async throws(Notion.Failure) -> JSON {
        try await self.contract.v1.pages.create(NotionContracts.API.V1.Pages.Request.Create(parent: parent, properties: properties, children: children, icon: icon, cover: cover))
    }
}

public import JSON
public import Notion_Types

extension Notion.Path.V1.Page {
    public struct Property: Sendable {
        package let contract: NotionContracts.API
        package let pageId: String
        package let propertyId: String
    }
}

extension Notion.Path.V1.Page {
    public func property(_ propertyId: String) -> Notion.Path.V1.Page.Property { .init(contract: contract, pageId: pageId, propertyId: propertyId) }
}

extension Notion.Path.V1.Page.Property {
    public func get(pageSize: Int32? = nil, startCursor: String? = nil) async throws(Notion.Failure) -> JSON {
        try await self.contract.v1.pages.properties.get(
            pageId: self.pageId,
            propertyId: self.propertyId,
            NotionContracts.API.V1.Pages.Properties.Request.GetQuery(pageSize: pageSize, startCursor: startCursor)
        )
    }
}

public import JSON
public import Notion_Types

extension Notion.Path.V1 {
    public struct Page: Sendable {
        package let contract: NotionContracts.API
        package let pageId: String
    }
}

extension Notion.Path.V1 {
    public func page(_ pageId: String) -> Notion.Path.V1.Page { .init(contract: contract, pageId: pageId) }
}

extension Notion.Path.V1.Page {
    public func get(filterProperties: String? = nil) async throws(Notion.Failure) -> JSON {
        try await self.contract.v1.pages.get(pageId: self.pageId, NotionContracts.API.V1.Pages.Request.GetQuery(filterProperties: filterProperties))
    }

    public func update(
        properties: JSON? = nil,
        inTrash: Bool? = nil,
        archived: Bool? = nil,
        icon: NotionContracts.API.V1.Pages.Request.Update.Icon? = nil,
        cover: NotionContracts.API.V1.Pages.Request.Update.Cover? = nil
    ) async throws(Notion.Failure) -> JSON {
        try await self.contract.v1.pages.update(
            pageId: self.pageId,
            NotionContracts.API.V1.Pages.Request.Update(properties: properties, inTrash: inTrash, archived: archived, icon: icon, cover: cover)
        )
    }

    public func move(parent: Notion.MovePageParentRequest) async throws(Notion.Failure) -> JSON {
        try await self.contract.v1.pages.move(pageId: self.pageId, NotionContracts.API.V1.Pages.Request.Move(parent: parent))
    }
}

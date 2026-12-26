public import JSON
public import Notion_Types

extension Notion.Path.V1 {
    public struct Comments: Sendable {
        package let contract: NotionContracts.API
    }
}

extension Notion.Path.V1 {
    public var comments: Notion.Path.V1.Comments { .init(contract: contract) }
}

extension Notion.Path.V1.Comments {
    public func get(blockId: String, startCursor: String? = nil, pageSize: Int32? = nil) async throws(Notion.Failure) -> JSON {
        try await self.contract.v1.comments.get(NotionContracts.API.V1.Comments.Request.GetQuery(blockId: blockId, startCursor: startCursor, pageSize: pageSize))
    }

    public func create(parent: NotionContracts.API.V1.Comments.Request.Create.Parent, richText: [NotionContracts.API.V1.Comments.Request.Create.RichText]) async throws(Notion.Failure) -> JSON {
        try await self.contract.v1.comments.create(NotionContracts.API.V1.Comments.Request.Create(parent: parent, richText: richText))
    }
}

public import JSON
public import Notion_Types

extension Notion.Path.V1.Block {
    public struct Children: Sendable {
        package let contract: NotionContracts.API
        package let blockId: String
    }
}

extension Notion.Path.V1.Block {
    public var children: Notion.Path.V1.Block.Children { .init(contract: contract, blockId: blockId) }
}

extension Notion.Path.V1.Block.Children {
    public func get(startCursor: String? = nil, pageSize: Int32? = nil) async throws(Notion.Failure) -> JSON {
        try await self.contract.v1.blocks.children.get(blockId: self.blockId, NotionContracts.API.V1.Blocks.Children.Request.GetQuery(startCursor: startCursor, pageSize: pageSize))
    }

    public func update(children: [Notion.BlockObjectRequest], after: String? = nil) async throws(Notion.Failure) -> JSON {
        try await self.contract.v1.blocks.children.update(blockId: self.blockId, NotionContracts.API.V1.Blocks.Children.Request.Update(children: children, after: after))
    }
}

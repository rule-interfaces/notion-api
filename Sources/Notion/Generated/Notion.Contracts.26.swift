public import JSON
public import Notion_Types

extension Notion.Path.V1 {
    public struct Block: Sendable {
        package let contract: NotionContracts.API
        package let blockId: String
    }
}

extension Notion.Path.V1 {
    public func block(_ blockId: String) -> Notion.Path.V1.Block { .init(contract: contract, blockId: blockId) }
}

extension Notion.Path.V1.Block {
    public func get() async throws(Notion.Failure) -> JSON { try await self.contract.v1.blocks.get(blockId: self.blockId) }

    public func update(type: JSON? = nil, archived: Bool? = nil) async throws(Notion.Failure) -> JSON {
        try await self.contract.v1.blocks.update(blockId: self.blockId, NotionContracts.API.V1.Blocks.Request.Update(type: type, archived: archived))
    }

    public func delete() async throws(Notion.Failure) -> JSON { try await self.contract.v1.blocks.delete(blockId: self.blockId) }
}

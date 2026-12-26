public import Notion_Types

extension Notion.Path.V1 {
    public struct Blocks: Sendable {
        package let contract: NotionContracts.API
    }
}

extension Notion.Path.V1 {
    public var blocks: Notion.Path.V1.Blocks { .init(contract: contract) }
}

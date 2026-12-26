public import Notion_Types

extension Notion.Path.V1.Page {
    public struct Properties: Sendable {
        package let contract: NotionContracts.API
        package let pageId: String
    }
}

extension Notion.Path.V1.Page {
    public var properties: Notion.Path.V1.Page.Properties { .init(contract: contract, pageId: pageId) }
}

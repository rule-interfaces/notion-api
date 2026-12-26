public import Notion_Types

extension Notion.Path.V1.Users {
    public struct Me: Sendable {
        package let contract: NotionContracts.API
    }
}

extension Notion.Path.V1.Users {
    public var me: Notion.Path.V1.Users.Me { .init(contract: contract) }
}

extension Notion.Path.V1.Users.Me {
    public func get() async throws(Notion.Failure) -> NotionContracts.API.V1.Users.Me.Reply.Get { try await self.contract.v1.users.me.get() }
}

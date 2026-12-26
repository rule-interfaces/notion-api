public import Coder
public import IETF_RFC_9562
public import JSON
public import Notion_Types

extension Notion.Path.V1 {
    public struct User: Sendable {
        package let contract: NotionContracts.API
        package let userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Notion.Path.V1 {
    public func user(_ userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Notion.Path.V1.User { .init(contract: contract, userId: userId) }
}

extension Notion.Path.V1.User {
    public func get() async throws(Notion.Failure) -> JSON { try await self.contract.v1.users.get(userId: self.userId) }
}

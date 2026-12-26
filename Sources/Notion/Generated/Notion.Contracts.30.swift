public import Notion_Types

extension Notion.Path.V1.Page {
    public struct Markdown: Sendable {
        package let contract: NotionContracts.API
        package let pageId: String
    }
}

extension Notion.Path.V1.Page {
    public var markdown: Notion.Path.V1.Page.Markdown { .init(contract: contract, pageId: pageId) }
}

extension Notion.Path.V1.Page.Markdown {
    public func get(includeTranscript: Bool? = nil) async throws(Notion.Failure) -> NotionContracts.API.V1.Pages.Markdown.Reply.Get {
        try await self.contract.v1.pages.markdown.get(pageId: self.pageId, NotionContracts.API.V1.Pages.Markdown.Request.GetQuery(includeTranscript: includeTranscript))
    }

    public func update(
        type: NotionContracts.API.V1.Pages.Markdown.Request.Update.TypeValue,
        replaceContent: NotionContracts.API.V1.Pages.Markdown.Request.Update.ReplaceContent? = nil,
        updateContent: NotionContracts.API.V1.Pages.Markdown.Request.Update.UpdateContent? = nil,
        insertContent: NotionContracts.API.V1.Pages.Markdown.Request.Update.InsertContent? = nil,
        replaceContentRange: NotionContracts.API.V1.Pages.Markdown.Request.Update.ReplaceContentRange? = nil
    ) async throws(Notion.Failure) -> NotionContracts.API.V1.Pages.Markdown.Reply.Update {
        try await self.contract.v1.pages.markdown.update(
            pageId: self.pageId,
            NotionContracts.API.V1.Pages.Markdown.Request.Update(
                type: type,
                replaceContent: replaceContent,
                updateContent: updateContent,
                insertContent: insertContent,
                replaceContentRange: replaceContentRange
            )
        )
    }
}

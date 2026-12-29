# notion-api

An unofficial interface for the Notion API. Not affiliated with or endorsed by Notion.

Use this package when a program reads or writes pages and databases in Notion.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/notion-api", branch: "main")`
- `.product(name: "Notion", package: "notion-api")`
- `.product(name: "Notion HTTP Client", package: "notion-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Notion Test Support", package: "notion-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Notion` (library)
- `Notion HTTP Client` (library)
- `Notion Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Notion

- `Notion.API` (typealias)
- `Notion.Failure` (enum)
- `Notion.Failure.Explanation` (struct)
- `Notion.Failure.Refusal` (struct)
- `Notion.Failure.Refusal.Body` (typealias)
- `Notion.Failure.Refusal.Buffer` (typealias)
- `Notion.Failure.Refusal.Failure` (typealias)
- `Notion.Failure.Refusal.Input` (typealias)
- `Notion.Failure.Refusal.Output` (typealias)
- `Notion.Path` (struct)
- `Notion.Path.V1` (struct)
- `Notion.Path.V1.Block` (struct)
- `Notion.Path.V1.Block.Children` (struct)
- `Notion.Path.V1.Blocks` (struct)
- `Notion.Path.V1.Comments` (struct)
- `Notion.Path.V1.DataSource` (struct)
- `Notion.Path.V1.DataSource.Templates` (struct)
- `Notion.Path.V1.DataSources` (struct)
- `Notion.Path.V1.Database` (struct)
- `Notion.Path.V1.Databases` (struct)
- `Notion.Path.V1.Page` (struct)
- `Notion.Path.V1.Page.Markdown` (struct)
- `Notion.Path.V1.Page.Properties` (struct)
- `Notion.Path.V1.Page.Property` (struct)
- `Notion.Path.V1.Pages` (struct)
- `Notion.Path.V1.Search` (struct)
- `Notion.Path.V1.User` (struct)
- `Notion.Path.V1.Users` (struct)
- `Notion.Path.V1.Users.Me` (struct)
- `Notion.Token` (struct)
- `Notion.Version` (struct)
- `NotionContracts` (enum)
- `NotionContracts.API` (struct)
- `NotionContracts.API.Interface` (protocol)
- `NotionContracts.API.V1` (struct)
- `NotionContracts.API.V1.Blocks` (struct)
- `NotionContracts.API.V1.Blocks.Children` (struct)
- `NotionContracts.API.V1.Blocks.Children.Interface` (protocol)
- `NotionContracts.API.V1.Blocks.Children.Request` (enum)
- `NotionContracts.API.V1.Blocks.Children.Request.GetQuery` (struct)
- `NotionContracts.API.V1.Blocks.Children.Request.Update` (struct)
- `NotionContracts.API.V1.Blocks.Interface` (protocol)
- `NotionContracts.API.V1.Blocks.Request` (enum)
- `NotionContracts.API.V1.Blocks.Request.Update` (struct)
- `NotionContracts.API.V1.Comments` (struct)
- `NotionContracts.API.V1.Comments.Interface` (protocol)
- `NotionContracts.API.V1.Comments.Request` (enum)
- `NotionContracts.API.V1.Comments.Request.Create` (struct)
- `NotionContracts.API.V1.Comments.Request.Create.Parent` (struct)
- `NotionContracts.API.V1.Comments.Request.Create.RichText` (struct)
- `NotionContracts.API.V1.Comments.Request.Create.RichText.Text` (struct)
- `NotionContracts.API.V1.Comments.Request.GetQuery` (struct)
- `NotionContracts.API.V1.DataSources` (struct)
- `NotionContracts.API.V1.DataSources.Interface` (protocol)
- `NotionContracts.API.V1.DataSources.Request` (enum)
- `NotionContracts.API.V1.DataSources.Request.Create` (struct)
- `NotionContracts.API.V1.DataSources.Request.Query` (struct)
- `NotionContracts.API.V1.DataSources.Request.Query2` (struct)
- `NotionContracts.API.V1.DataSources.Request.Update` (struct)
- `NotionContracts.API.V1.DataSources.Templates` (struct)
- `NotionContracts.API.V1.DataSources.Templates.Interface` (protocol)
- `NotionContracts.API.V1.DataSources.Templates.Request` (enum)
- `NotionContracts.API.V1.DataSources.Templates.Request.GetQuery` (struct)
- `NotionContracts.API.V1.Databases` (struct)
- `NotionContracts.API.V1.Databases.Interface` (protocol)
- `NotionContracts.API.V1.Interface` (protocol)
- `NotionContracts.API.V1.Pages` (struct)
- `NotionContracts.API.V1.Pages.Interface` (protocol)
- `NotionContracts.API.V1.Pages.Markdown` (struct)
- `NotionContracts.API.V1.Pages.Markdown.Interface` (protocol)
- `NotionContracts.API.V1.Pages.Markdown.Reply` (enum)
- `NotionContracts.API.V1.Pages.Markdown.Reply.Get` (struct)
- `NotionContracts.API.V1.Pages.Markdown.Reply.Update` (struct)
- `NotionContracts.API.V1.Pages.Markdown.Request` (enum)
- `NotionContracts.API.V1.Pages.Markdown.Request.GetQuery` (struct)
- `NotionContracts.API.V1.Pages.Markdown.Request.Update` (struct)
- `NotionContracts.API.V1.Pages.Markdown.Request.Update.InsertContent` (struct)
- `NotionContracts.API.V1.Pages.Markdown.Request.Update.InsertContent.Position` (struct)
- `NotionContracts.API.V1.Pages.Markdown.Request.Update.InsertContent.Position.TypeValue` (enum)
- `NotionContracts.API.V1.Pages.Markdown.Request.Update.ReplaceContent` (struct)
- `NotionContracts.API.V1.Pages.Markdown.Request.Update.ReplaceContentRange` (struct)
- `NotionContracts.API.V1.Pages.Markdown.Request.Update.TypeValue` (enum)
- `NotionContracts.API.V1.Pages.Markdown.Request.Update.UpdateContent` (struct)
- `NotionContracts.API.V1.Pages.Markdown.Request.Update.UpdateContent.ContentUpdates` (struct)
- `NotionContracts.API.V1.Pages.Properties` (struct)
- `NotionContracts.API.V1.Pages.Properties.Interface` (protocol)
- `NotionContracts.API.V1.Pages.Properties.Request` (enum)
- `NotionContracts.API.V1.Pages.Properties.Request.GetQuery` (struct)
- `NotionContracts.API.V1.Pages.Request` (enum)
- `NotionContracts.API.V1.Pages.Request.Create` (struct)
- `NotionContracts.API.V1.Pages.Request.GetQuery` (struct)
- `NotionContracts.API.V1.Pages.Request.Move` (struct)
- `NotionContracts.API.V1.Pages.Request.Update` (struct)
- `NotionContracts.API.V1.Pages.Request.Update.Cover` (struct)
- `NotionContracts.API.V1.Pages.Request.Update.Cover.External` (struct)
- `NotionContracts.API.V1.Pages.Request.Update.Icon` (struct)
- `NotionContracts.API.V1.Search` (struct)
- `NotionContracts.API.V1.Search.Interface` (protocol)
- `NotionContracts.API.V1.Search.Request` (enum)
- `NotionContracts.API.V1.Search.Request.Create` (struct)
- `NotionContracts.API.V1.Search.Request.Create.Filter` (struct)
- `NotionContracts.API.V1.Search.Request.Create.Filter.Value` (enum)
- `NotionContracts.API.V1.Search.Request.Create.Sort` (struct)
- `NotionContracts.API.V1.Users` (struct)
- `NotionContracts.API.V1.Users.Interface` (protocol)
- `NotionContracts.API.V1.Users.Me` (struct)
- `NotionContracts.API.V1.Users.Me.Interface` (protocol)
- `NotionContracts.API.V1.Users.Me.Reply` (enum)
- `NotionContracts.API.V1.Users.Me.Reply.Get` (struct)
- `NotionContracts.API.V1.Users.Me.Reply.Get.Bot` (struct)
- `NotionContracts.API.V1.Users.Me.Reply.Get.Bot.Owner` (struct)
- `NotionContracts.API.V1.Users.Me.Reply.Get.Bot.Owner.User` (struct)
- `NotionContracts.API.V1.Users.Me.Reply.Get.Bot.Owner.User.Person` (struct)
- `NotionContracts.API.V1.Users.Request` (enum)
- `NotionContracts.API.V1.Users.Request.GetQuery` (struct)

### Notion_Test_Support

- `NotionContracts.API.Laws` (enum)

### Notion_Types

- `Notion` (enum)
- `Notion.Alternatives` (struct)
- `Notion.Alternatives.Buffer` (typealias)
- `Notion.Alternatives.Failure` (typealias)
- `Notion.Alternatives.Input` (typealias)
- `Notion.BlockObjectRequest` (enum)
- `Notion.BulletedListItemBlockRequest` (struct)
- `Notion.BulletedListItemBlockRequest.BulletedListItem` (struct)
- `Notion.DataSourceIdParentRequest` (struct)
- `Notion.MovePageParentRequest` (enum)
- `Notion.MovePageParentRequest.DatabaseId` (struct)
- `Notion.MovePageParentRequest.DatabaseId.TypeValue` (enum)
- `Notion.MovePageParentRequest.PageId` (struct)
- `Notion.MovePageParentRequest.PageId.TypeValue` (enum)
- `Notion.MovePageParentRequest.Workspace` (struct)
- `Notion.MovePageParentRequest.Workspace.TypeValue` (enum)
- `Notion.PageIdParentRequest` (struct)
- `Notion.ParagraphBlockRequest` (struct)
- `Notion.ParagraphBlockRequest.Paragraph` (struct)
- `Notion.ParentRequest` (enum)
- `Notion.ParentRequest.Workspace` (struct)
- `Notion.ParentRequest.Workspace.TypeValue` (enum)
- `Notion.RichTextRequest` (struct)
- `Notion.RichTextRequest.Text` (struct)
- `Notion.RichTextRequest.Text.Link` (struct)
- `Notion.SortObject` (struct)
- `Notion.SortObject.Direction` (enum)

## Operations

### `NotionContracts.API.V1.Blocks`

- `get(blockId:)`: `GET /v1/blocks/{blockId}`
- `update(blockId:_:)`: `PATCH /v1/blocks/{blockId}`
- `delete(blockId:)`: `DELETE /v1/blocks/{blockId}`

### `NotionContracts.API.V1.Blocks.Children`

- `get(blockId:_:)`: `GET /v1/blocks/{blockId}/children`
- `update(blockId:_:)`: `PATCH /v1/blocks/{blockId}/children`

### `NotionContracts.API.V1.Comments`

- `get(_:)`: `GET /v1/comments`
- `create(_:)`: `POST /v1/comments`

### `NotionContracts.API.V1.DataSources`

- `query(dataSourceId:_:_:)`: `POST /v1/data_sources/{dataSourceId}/query`
- `get(dataSourceId:)`: `GET /v1/data_sources/{dataSourceId}`
- `update(dataSourceId:_:)`: `PATCH /v1/data_sources/{dataSourceId}`
- `create(_:)`: `POST /v1/data_sources`

### `NotionContracts.API.V1.DataSources.Templates`

- `get(dataSourceId:_:)`: `GET /v1/data_sources/{dataSourceId}/templates`

### `NotionContracts.API.V1.Databases`

- `get(databaseId:)`: `GET /v1/databases/{databaseId}`

### `NotionContracts.API.V1.Pages`

- `get(pageId:_:)`: `GET /v1/pages/{pageId}`
- `update(pageId:_:)`: `PATCH /v1/pages/{pageId}`
- `create(_:)`: `POST /v1/pages`
- `move(pageId:_:)`: `POST /v1/pages/{pageId}/move`

### `NotionContracts.API.V1.Pages.Markdown`

- `get(pageId:_:)`: `GET /v1/pages/{pageId}/markdown`
- `update(pageId:_:)`: `PATCH /v1/pages/{pageId}/markdown`

### `NotionContracts.API.V1.Pages.Properties`

- `get(pageId:propertyId:_:)`: `GET /v1/pages/{pageId}/properties/{propertyId}`

### `NotionContracts.API.V1.Search`

- `create(_:)`: `POST /v1/search`

### `NotionContracts.API.V1.Users`

- `get(userId:)`: `GET /v1/users/{userId}`
- `get(_:)`: `GET /v1/users`

### `NotionContracts.API.V1.Users.Me`

- `get()`: `GET /v1/users/me`

## Laws

- `Notion.API.Laws.answers(_:as:)`
- `Notion.API.Laws.reads(_:)`

## Left out

The package is written from the description that Notion publishes under the MIT licence in [makenotion/notion-mcp-server](https://github.com/makenotion/notion-mcp-server) (24 operations, API version 2025-09-03). It does not hold Notion's whole API. It is independent of Notion.

- Not in that description, so not here: agents, AI plugins and skills, async tasks, meeting notes, custom blocks and emojis, creating a database at `/v1/databases`, file uploads, OAuth tokens, sessions, views, and reading one comment by its id.
- 21 of the 24 successful replies are described as a bare object, so those calls return `JSON`.
- `Notion-Version` is not an argument of any call. `Notion.client` sends 2025-09-03, and 2026-03-11 to a page's Markdown, the only calls the description gives that version.
- In "create a page", the description types `children`, `icon` and `cover` as text; they are corrected to objects in `Tests/Fixtures/profile.json`.

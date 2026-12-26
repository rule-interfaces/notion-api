# notion-api

An unofficial interface for the Notion API. Not affiliated with Notion.

Use this package when a program reads or writes pages and databases in Notion.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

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

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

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

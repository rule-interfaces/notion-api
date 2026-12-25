# notion-api

An unofficial interface for the Notion API. Not affiliated with Notion.

Use this package when a program reads or writes pages and databases in Notion.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/notion-api", branch: "main")`
- `.product(name: "Notion", package: "notion-api")`
- `.product(name: "Notion HTTP Client", package: "notion-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Notion Test Support", package: "notion-api")`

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

### `Notion.API.V1.Blocks`

- `get(blockId:)`: `GET /`
- `update(blockId:_:)`: `PATCH /`
- `delete(blockId:)`: `DELETE /`

### `Notion.API.V1.Blocks.Children`

- `get(blockId:_:)`: `GET /`
- `update(blockId:_:)`: `PATCH /`

### `Notion.API.V1.Comments`

- `get(_:)`: `GET /`
- `create(_:)`: `POST /`

### `Notion.API.V1.DataSources`

- `query(dataSourceId:_:_:)`: `POST /`
- `get(dataSourceId:)`: `GET /`
- `update(dataSourceId:_:)`: `PATCH /`
- `create(_:)`: `POST /`

### `Notion.API.V1.DataSources.Templates`

- `get(dataSourceId:_:)`: `GET /`

### `Notion.API.V1.Databases`

- `get(databaseId:)`: `GET /`

### `Notion.API.V1.Pages`

- `get(pageId:_:)`: `GET /`
- `update(pageId:_:)`: `PATCH /`
- `create(_:)`: `POST /`
- `move(pageId:_:)`: `POST /`

### `Notion.API.V1.Pages.Markdown`

- `get(pageId:_:)`: `GET /`
- `update(pageId:_:)`: `PATCH /`

### `Notion.API.V1.Pages.Properties`

- `get(pageId:propertyId:_:)`: `GET /`

### `Notion.API.V1.Search`

- `create(_:)`: `POST /`

### `Notion.API.V1.Users`

- `get(userId:)`
- `get(_:)`

### `Notion.API.V1.Users.Me`

- `get()`: `GET /`

## Laws

- `Notion.API.Laws.answers(_:as:)`
- `Notion.API.Laws.reads(_:)`

## Left out

The package is written from the description that Notion publishes under the MIT licence in [makenotion/notion-mcp-server](https://github.com/makenotion/notion-mcp-server) (24 operations, API version 2025-09-03). It does not hold Notion's whole API. It is independent of Notion.

- Not in that description, so not here: agents, AI plugins and skills, async tasks, meeting notes, custom blocks and emojis, creating a database at `/v1/databases`, file uploads, OAuth tokens, sessions, views, and reading one comment by its id.
- 21 of the 24 successful replies are described as a bare object, so those calls return `JSON`.
- `Notion-Version` is not an argument of any call. `Notion.client` sends 2025-09-03, and 2026-03-11 to a page's Markdown, the only calls the description gives that version.
- In "create a page", the description types `children`, `icon` and `cover` as text; they are corrected to objects in `Tests/Fixtures/profile.json`.

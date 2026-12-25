public import JSON

extension Notion.Path {
    public struct V1: Sendable {
        let contract: Notion.API
        public var users: Notion.Path.V1.Users { .init(contract: contract) }
        public var search: Notion.Path.V1.Search { .init(contract: contract) }
        public var blocks: Notion.Path.V1.Blocks { .init(contract: contract) }
        public var pages: Notion.Path.V1.Pages { .init(contract: contract) }
        public var comments: Notion.Path.V1.Comments { .init(contract: contract) }
        public var dataSources: Notion.Path.V1.DataSources { .init(contract: contract) }
        public var databases: Notion.Path.V1.Databases { .init(contract: contract) }
        public func user(_ userId: String) -> Notion.Path.V1.User { .init(contract: contract, userId: userId) }
        public func block(_ blockId: String) -> Notion.Path.V1.Block { .init(contract: contract, blockId: blockId) }
        public func page(_ pageId: String) -> Notion.Path.V1.Page { .init(contract: contract, pageId: pageId) }
        public func dataSource(_ dataSourceId: String) -> Notion.Path.V1.DataSource { .init(contract: contract, dataSourceId: dataSourceId) }
        public func database(_ databaseId: String) -> Notion.Path.V1.Database { .init(contract: contract, databaseId: databaseId) }

        public struct Users: Sendable {
            let contract: Notion.API
            public var me: Notion.Path.V1.Users.Me { .init(contract: contract) }
            public func get(startCursor: String? = nil, pageSize: Int64? = nil) async throws(Notion.Failure) -> JSON {
                try await self.contract.v1.users.get(Notion.API.V1.Users.Request.GetQueryQuery(startCursor: startCursor, pageSize: pageSize))
            }

            public struct Me: Sendable {
                let contract: Notion.API
                public func get() async throws(Notion.Failure) -> Notion.API.V1.Users.Me.Reply.Get { try await self.contract.v1.users.me.get() }
            }
        }

        public struct Search: Sendable {
            let contract: Notion.API
            public func create(
                query: String? = nil,
                sort: Notion.API.V1.Search.Request.Create.Sort? = nil,
                filter: Notion.API.V1.Search.Request.Create.Filter? = nil,
                startCursor: String? = nil,
                pageSize: Int64? = nil
            ) async throws(Notion.Failure) -> JSON {
                try await self.contract.v1.search.create(Notion.API.V1.Search.Request.Create(query: query, sort: sort, filter: filter, startCursor: startCursor, pageSize: pageSize))
            }
        }

        public struct Blocks: Sendable {
            let contract: Notion.API
        }

        public struct Pages: Sendable {
            let contract: Notion.API
            public func create(parent: Notion.ParentRequest, properties: JSON, children: [JSON]? = nil, icon: JSON? = nil, cover: JSON? = nil) async throws(Notion.Failure) -> JSON {
                try await self.contract.v1.pages.create(Notion.API.V1.Pages.Request.Create(parent: parent, properties: properties, children: children, icon: icon, cover: cover))
            }
        }

        public struct Comments: Sendable {
            let contract: Notion.API
            public func get(blockId: String, startCursor: String? = nil, pageSize: Int64? = nil) async throws(Notion.Failure) -> JSON {
                try await self.contract.v1.comments.get(Notion.API.V1.Comments.Request.GetQuery(blockId: blockId, startCursor: startCursor, pageSize: pageSize))
            }
            public func create(parent: Notion.API.V1.Comments.Request.Create.Parent, richText: [Notion.API.V1.Comments.Request.Create.RichText]) async throws(Notion.Failure) -> JSON {
                try await self.contract.v1.comments.create(Notion.API.V1.Comments.Request.Create(parent: parent, richText: richText))
            }
        }

        public struct DataSources: Sendable {
            let contract: Notion.API
            public func create(parent: Notion.PageIdParentRequest, properties: JSON, title: [Notion.RichTextRequest]? = nil) async throws(Notion.Failure) -> JSON {
                try await self.contract.v1.dataSources.create(Notion.API.V1.DataSources.Request.Create(parent: parent, properties: properties, title: title))
            }
        }

        public struct Databases: Sendable {
            let contract: Notion.API
        }

        public struct User: Sendable {
            let contract: Notion.API
            let userId: String
            public func get() async throws(Notion.Failure) -> JSON { try await self.contract.v1.users.get(userId: self.userId) }
        }

        public struct Block: Sendable {
            let contract: Notion.API
            let blockId: String
            public var children: Notion.Path.V1.Block.Children { .init(contract: contract, blockId: blockId) }
            public func get() async throws(Notion.Failure) -> JSON { try await self.contract.v1.blocks.get(blockId: self.blockId) }
            public func update(type: JSON? = nil, archived: Bool? = nil) async throws(Notion.Failure) -> JSON {
                try await self.contract.v1.blocks.update(blockId: self.blockId, Notion.API.V1.Blocks.Request.Update(type: type, archived: archived))
            }
            public func delete() async throws(Notion.Failure) -> JSON { try await self.contract.v1.blocks.delete(blockId: self.blockId) }

            public struct Children: Sendable {
                let contract: Notion.API
                let blockId: String
                public func get(startCursor: String? = nil, pageSize: Int64? = nil) async throws(Notion.Failure) -> JSON {
                    try await self.contract.v1.blocks.children.get(blockId: self.blockId, Notion.API.V1.Blocks.Children.Request.GetQuery(startCursor: startCursor, pageSize: pageSize))
                }
                public func update(children: [Notion.BlockObjectRequest], after: String? = nil) async throws(Notion.Failure) -> JSON {
                    try await self.contract.v1.blocks.children.update(blockId: self.blockId, Notion.API.V1.Blocks.Children.Request.Update(children: children, after: after))
                }
            }
        }

        public struct Page: Sendable {
            let contract: Notion.API
            let pageId: String
            public var properties: Notion.Path.V1.Page.Properties { .init(contract: contract, pageId: pageId) }
            public var markdown: Notion.Path.V1.Page.Markdown { .init(contract: contract, pageId: pageId) }
            public func property(_ propertyId: String) -> Notion.Path.V1.Page.Property { .init(contract: contract, pageId: pageId, propertyId: propertyId) }
            public func get(filterProperties: String? = nil) async throws(Notion.Failure) -> JSON {
                try await self.contract.v1.pages.get(pageId: self.pageId, Notion.API.V1.Pages.Request.GetQuery(filterProperties: filterProperties))
            }
            public func update(
                properties: JSON? = nil,
                inTrash: Bool? = nil,
                archived: Bool? = nil,
                icon: Notion.API.V1.Pages.Request.Update.Icon? = nil,
                cover: Notion.API.V1.Pages.Request.Update.Cover? = nil
            ) async throws(Notion.Failure) -> JSON {
                try await self.contract.v1.pages.update(pageId: self.pageId, Notion.API.V1.Pages.Request.Update(properties: properties, inTrash: inTrash, archived: archived, icon: icon, cover: cover))
            }
            public func move(parent: Notion.MovePageParentRequest) async throws(Notion.Failure) -> JSON {
                try await self.contract.v1.pages.move(pageId: self.pageId, Notion.API.V1.Pages.Request.Move(parent: parent))
            }

            public struct Properties: Sendable {
                let contract: Notion.API
                let pageId: String
            }

            public struct Markdown: Sendable {
                let contract: Notion.API
                let pageId: String
                public func get(includeTranscript: Bool? = nil) async throws(Notion.Failure) -> Notion.API.V1.Pages.Markdown.Reply.Get {
                    try await self.contract.v1.pages.markdown.get(pageId: self.pageId, Notion.API.V1.Pages.Markdown.Request.GetQuery(includeTranscript: includeTranscript))
                }
                public func update(
                    type: Notion.API.V1.Pages.Markdown.Request.Update.TypeValue,
                    replaceContent: Notion.API.V1.Pages.Markdown.Request.Update.ReplaceContent? = nil,
                    updateContent: Notion.API.V1.Pages.Markdown.Request.Update.UpdateContent? = nil,
                    insertContent: Notion.API.V1.Pages.Markdown.Request.Update.InsertContent? = nil,
                    replaceContentRange: Notion.API.V1.Pages.Markdown.Request.Update.ReplaceContentRange? = nil
                ) async throws(Notion.Failure) -> Notion.API.V1.Pages.Markdown.Reply.Update {
                    try await self.contract.v1.pages.markdown.update(
                        pageId: self.pageId,
                        Notion.API.V1.Pages.Markdown.Request.Update(
                            type: type,
                            replaceContent: replaceContent,
                            updateContent: updateContent,
                            insertContent: insertContent,
                            replaceContentRange: replaceContentRange
                        )
                    )
                }
            }

            public struct Property: Sendable {
                let contract: Notion.API
                let pageId: String
                let propertyId: String
                public func get(pageSize: Int64? = nil, startCursor: String? = nil) async throws(Notion.Failure) -> JSON {
                    try await self.contract.v1.pages.properties.get(
                        pageId: self.pageId,
                        propertyId: self.propertyId,
                        Notion.API.V1.Pages.Properties.Request.GetQuery(pageSize: pageSize, startCursor: startCursor)
                    )
                }
            }
        }

        public struct DataSource: Sendable {
            let contract: Notion.API
            let dataSourceId: String
            public var templates: Notion.Path.V1.DataSource.Templates { .init(contract: contract, dataSourceId: dataSourceId) }
            public func query(_ query: Notion.API.V1.DataSources.Request.QueryQuery, _ request: Notion.API.V1.DataSources.Request.Query) async throws(Notion.Failure) -> JSON {
                try await self.contract.v1.dataSources.query(dataSourceId: self.dataSourceId, query, request)
            }
            public func get() async throws(Notion.Failure) -> JSON { try await self.contract.v1.dataSources.get(dataSourceId: self.dataSourceId) }
            public func update(title: [Notion.RichTextRequest]? = nil, description: [Notion.RichTextRequest]? = nil, properties: JSON? = nil) async throws(Notion.Failure) -> JSON {
                try await self.contract.v1.dataSources.update(dataSourceId: self.dataSourceId, Notion.API.V1.DataSources.Request.Update(title: title, description: description, properties: properties))
            }

            public struct Templates: Sendable {
                let contract: Notion.API
                let dataSourceId: String
                public func get(startCursor: String? = nil, pageSize: Int64? = nil) async throws(Notion.Failure) -> JSON {
                    try await self.contract.v1.dataSources.templates.get(
                        dataSourceId: self.dataSourceId,
                        Notion.API.V1.DataSources.Templates.Request.GetQuery(startCursor: startCursor, pageSize: pageSize)
                    )
                }
            }
        }

        public struct Database: Sendable {
            let contract: Notion.API
            let databaseId: String
            public func get() async throws(Notion.Failure) -> JSON { try await self.contract.v1.databases.get(databaseId: self.databaseId) }
        }
    }
}

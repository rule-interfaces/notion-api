public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Notion.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pages: Pages.Interface, Sendable {
        public protocol Interface {
            var properties: Notion.API.V1.Pages.Properties { get }
            var markdown: Notion.API.V1.Pages.Markdown { get }
            func get(pageId: String, _ query: Notion.API.V1.Pages.Request.GetQuery) async throws(Notion.Failure) -> JSON
            func update(pageId: String, _ request: Notion.API.V1.Pages.Request.Update) async throws(Notion.Failure) -> JSON
            func create(_ request: Notion.API.V1.Pages.Request.Create) async throws(Notion.Failure) -> JSON
            func move(pageId: String, _ request: Notion.API.V1.Pages.Request.Move) async throws(Notion.Failure) -> JSON
        }
    }
}

extension Notion.API.V1.Pages: HTTP.Interface {}

extension Notion.API.V1.Pages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/pages"
        \.pageId
        HTTP.Query.form(Notion.API.V1.Pages.Request.GetQuery.self)
    }
}

extension Notion.API.V1.Pages.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/pages"
        \.pageId
        HTTP.Body.json(Notion.API.V1.Pages.Request.Update.self)
    }
}

extension Notion.API.V1.Pages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/pages"
        HTTP.Body.json(Notion.API.V1.Pages.Request.Create.self)
    }
}

extension Notion.API.V1.Pages.Move: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/pages"
        \.pageId
        "move"
        HTTP.Body.json(Notion.API.V1.Pages.Request.Move.self)
    }
}

extension Notion.API.V1.Pages {
    public enum Request {}
}

extension Notion.API.V1.Pages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var filterProperties: String?

        public init(filterProperties: String? = nil) {
            self.filterProperties = filterProperties
        }
    }
}

extension Notion.API.V1.Pages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var properties: JSON?
        public var inTrash: Bool?
        public var archived: Bool?
        public var icon: Notion.API.V1.Pages.Request.Update.Icon?
        public var cover: Notion.API.V1.Pages.Request.Update.Cover?

        public init(properties: JSON? = nil, inTrash: Bool? = nil, archived: Bool? = nil, icon: Notion.API.V1.Pages.Request.Update.Icon? = nil, cover: Notion.API.V1.Pages.Request.Update.Cover? = nil)
        {
            self.properties = properties
            self.inTrash = inTrash
            self.archived = archived
            self.icon = icon
            self.cover = cover
        }
    }
}

extension Notion.API.V1.Pages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var parent: Notion.ParentRequest
        public var properties: JSON
        public var children: [JSON]?
        public var icon: JSON?
        public var cover: JSON?

        public init(parent: Notion.ParentRequest, properties: JSON, children: [JSON]? = nil, icon: JSON? = nil, cover: JSON? = nil) {
            self.parent = parent
            self.properties = properties
            self.children = children
            self.icon = icon
            self.cover = cover
        }
    }
}

extension Notion.API.V1.Pages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Move: Hashable, Sendable, JSON.Coded {
        public var parent: Notion.MovePageParentRequest

        public init(parent: Notion.MovePageParentRequest) {
            self.parent = parent
        }
    }
}

extension Notion.API.V1.Pages.Request.Update.Cover {
    @Coded(keys: .snake, nulls: .omitted)
    public struct External: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension Notion.API.V1.Pages.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Icon: Hashable, Sendable, JSON.Coded {
        public var emoji: String

        public init(emoji: String) {
            self.emoji = emoji
        }
    }
}

extension Notion.API.V1.Pages.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cover: Hashable, Sendable, JSON.Coded {
        public var external: Notion.API.V1.Pages.Request.Update.Cover.External
        public var type: String?

        public init(external: Notion.API.V1.Pages.Request.Update.Cover.External, type: String? = nil) {
            self.external = external
            self.type = type
        }
    }
}

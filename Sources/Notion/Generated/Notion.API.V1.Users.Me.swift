public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Notion.API.V1.Users {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Me: Me.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Notion.Failure) -> Notion.API.V1.Users.Me.Reply.Get
        }
    }
}

extension Notion.API.V1.Users.Me: HTTP.Interface {}

extension Notion.API.V1.Users.Me.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users/me"
    }
}

extension Notion.API.V1.Users.Me {
    public enum Reply {}
}

extension Notion.API.V1.Users.Me.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var name: String?
        public var avatarUrl: JSON?
        public var type: String?
        public var bot: Notion.API.V1.Users.Me.Reply.Get.Bot?

        public init(object: String? = nil, id: String? = nil, name: String? = nil, avatarUrl: JSON? = nil, type: String? = nil, bot: Notion.API.V1.Users.Me.Reply.Get.Bot? = nil) {
            self.object = object
            self.id = id
            self.name = name
            self.avatarUrl = avatarUrl
            self.type = type
            self.bot = bot
        }
    }
}

extension Notion.API.V1.Users.Me.Reply.Get.Bot.Owner.User {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Person: Hashable, Sendable, JSON.Coded {
        public var email: String?

        public init(email: String? = nil) {
            self.email = email
        }
    }
}

extension Notion.API.V1.Users.Me.Reply.Get.Bot.Owner {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var name: String?
        public var avatarUrl: JSON?
        public var type: String?
        public var person: Notion.API.V1.Users.Me.Reply.Get.Bot.Owner.User.Person?

        public init(object: String? = nil, id: String? = nil, name: String? = nil, avatarUrl: JSON? = nil, type: String? = nil, person: Notion.API.V1.Users.Me.Reply.Get.Bot.Owner.User.Person? = nil) {
            self.object = object
            self.id = id
            self.name = name
            self.avatarUrl = avatarUrl
            self.type = type
            self.person = person
        }
    }
}

extension Notion.API.V1.Users.Me.Reply.Get.Bot {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var user: Notion.API.V1.Users.Me.Reply.Get.Bot.Owner.User?

        public init(type: String? = nil, user: Notion.API.V1.Users.Me.Reply.Get.Bot.Owner.User? = nil) {
            self.type = type
            self.user = user
        }
    }
}

extension Notion.API.V1.Users.Me.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bot: Hashable, Sendable, JSON.Coded {
        public var owner: Notion.API.V1.Users.Me.Reply.Get.Bot.Owner?

        public init(owner: Notion.API.V1.Users.Me.Reply.Get.Bot.Owner? = nil) {
            self.owner = owner
        }
    }
}

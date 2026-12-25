public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Notion.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var users: Notion.API.V1.Users { get }
            var search: Notion.API.V1.Search { get }
            var blocks: Notion.API.V1.Blocks { get }
            var pages: Notion.API.V1.Pages { get }
            var comments: Notion.API.V1.Comments { get }
            var dataSources: Notion.API.V1.DataSources { get }
            var databases: Notion.API.V1.Databases { get }
        }
    }
}

extension Notion.API.V1: HTTP.Interface {}

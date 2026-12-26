public import HTTP
public import HTTP_Router_Interface
public import Interface

extension NotionContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var users: NotionContracts.API.V1.Users { get }
            var search: NotionContracts.API.V1.Search { get }
            var blocks: NotionContracts.API.V1.Blocks { get }
            var pages: NotionContracts.API.V1.Pages { get }
            var comments: NotionContracts.API.V1.Comments { get }
            var dataSources: NotionContracts.API.V1.DataSources { get }
            var databases: NotionContracts.API.V1.Databases { get }
        }
    }
}

extension NotionContracts.API.V1: HTTP.Interface {}

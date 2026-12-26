public import HTTP
public import HTTP_Router_Interface
public import Interface

extension NotionContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: NotionContracts.API.V1 { get }
        }
    }
}

extension NotionContracts.API: HTTP.Interface {}

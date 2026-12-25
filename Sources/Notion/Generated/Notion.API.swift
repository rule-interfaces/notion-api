public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Notion {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: Notion.API.V1 { get }
        }
    }
}

extension Notion.API: HTTP.Interface {}

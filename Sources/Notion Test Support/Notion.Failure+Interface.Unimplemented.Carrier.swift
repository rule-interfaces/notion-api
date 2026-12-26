public import Interface
public import Notion

extension Notion.Failure: Interface::Interface.Unimplemented.Carrier {
    public static func unimplemented(_ error: Interface::Interface.Unimplemented.Error) -> Self { .unreachable }
}

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Notion
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("NotionContracts.API.V1.Users.Me.Get.route", expected: 2) { Benchmark.consume(NotionContracts.API.V1.Users.Me.Get.route) }
            Self.record("NotionContracts.API.V1.Users.GetUserId.route", expected: 2) { Benchmark.consume(NotionContracts.API.V1.Users.GetUserId.route) }
            Self.record("NotionContracts.API.V1.Users.GetQuery.route", expected: 2) { Benchmark.consume(NotionContracts.API.V1.Users.GetQuery.route) }
            Self.record("NotionContracts.API.V1.Search.Create.route", expected: 2) { Benchmark.consume(NotionContracts.API.V1.Search.Create.route) }
            Self.record("NotionContracts.API.V1.Blocks.Children.Get.route", expected: 3) { Benchmark.consume(NotionContracts.API.V1.Blocks.Children.Get.route) }
            Self.record("NotionContracts.API.V1.Blocks.Children.Update.route", expected: 3) { Benchmark.consume(NotionContracts.API.V1.Blocks.Children.Update.route) }
            Self.record("NotionContracts.API.V1.Blocks.Get.route", expected: 2) { Benchmark.consume(NotionContracts.API.V1.Blocks.Get.route) }
            Self.record("NotionContracts.API.V1.Blocks.Update.route", expected: 2) { Benchmark.consume(NotionContracts.API.V1.Blocks.Update.route) }
            Self.record("NotionContracts.API.V1.Blocks.Delete.route", expected: 2) { Benchmark.consume(NotionContracts.API.V1.Blocks.Delete.route) }
            Self.record("NotionContracts.API.V1.Pages.Properties.Get.route", expected: 3) { Benchmark.consume(NotionContracts.API.V1.Pages.Properties.Get.route) }
            Self.record("NotionContracts.API.V1.Pages.Markdown.Get.route", expected: 3) { Benchmark.consume(NotionContracts.API.V1.Pages.Markdown.Get.route) }
            Self.record("NotionContracts.API.V1.Pages.Markdown.Update.route", expected: 3) { Benchmark.consume(NotionContracts.API.V1.Pages.Markdown.Update.route) }
            Self.record("NotionContracts.API.V1.Pages.Get.route", expected: 2) { Benchmark.consume(NotionContracts.API.V1.Pages.Get.route) }
            Self.record("NotionContracts.API.V1.Pages.Update.route", expected: 2) { Benchmark.consume(NotionContracts.API.V1.Pages.Update.route) }
            Self.record("NotionContracts.API.V1.Pages.Create.route", expected: 2) { Benchmark.consume(NotionContracts.API.V1.Pages.Create.route) }
            Self.record("NotionContracts.API.V1.Pages.Move.route", expected: 3) { Benchmark.consume(NotionContracts.API.V1.Pages.Move.route) }
            Self.record("NotionContracts.API.V1.Comments.Get.route", expected: 2) { Benchmark.consume(NotionContracts.API.V1.Comments.Get.route) }
            Self.record("NotionContracts.API.V1.Comments.Create.route", expected: 2) { Benchmark.consume(NotionContracts.API.V1.Comments.Create.route) }
            Self.record("NotionContracts.API.V1.DataSources.Templates.Get.route", expected: 3) { Benchmark.consume(NotionContracts.API.V1.DataSources.Templates.Get.route) }
            Self.record("NotionContracts.API.V1.DataSources.Query.route", expected: 3) { Benchmark.consume(NotionContracts.API.V1.DataSources.Query.route) }
            Self.record("NotionContracts.API.V1.DataSources.Get.route", expected: 2) { Benchmark.consume(NotionContracts.API.V1.DataSources.Get.route) }
            Self.record("NotionContracts.API.V1.DataSources.Update.route", expected: 2) { Benchmark.consume(NotionContracts.API.V1.DataSources.Update.route) }
            Self.record("NotionContracts.API.V1.DataSources.Create.route", expected: 2) { Benchmark.consume(NotionContracts.API.V1.DataSources.Create.route) }
            Self.record("NotionContracts.API.V1.Databases.Get.route", expected: 2) { Benchmark.consume(NotionContracts.API.V1.Databases.Get.route) }
        }
    }
#endif

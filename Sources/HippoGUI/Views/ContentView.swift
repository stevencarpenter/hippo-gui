import SwiftUI

struct ContentView: View {
    @Environment(\.brainClient) private var brainClient
    @AppStorage("selectedTab") private var selectedTabRawValue = SidebarSection.query.rawValue

    private var selection: Binding<SidebarSection?> {
        Binding(
            get: { SidebarSection(rawValue: selectedTabRawValue) ?? .query },
            set: { selectedTabRawValue = ($0 ?? .query).rawValue }
        )
    }

    var body: some View {
        NavigationSplitView {
            List(selection: selection) {
                ForEach(SidebarSection.allCases) { section in
                    Label(section.title, systemImage: section.systemImage)
                        .tag(section)
                }
            }
            .navigationTitle("Hippo")
        } detail: {
            switch SidebarSection(rawValue: selectedTabRawValue) ?? .query {
            case .query:
                QueryAskView(client: brainClient)
            case .knowledge:
                KnowledgeView(client: brainClient)
            case .events:
                EventBrowserView(client: brainClient)
            case .status:
                StatusView(client: brainClient)
            }
        }
        .navigationSplitViewStyle(.balanced)
        .frame(minWidth: 800, minHeight: 500)
    }
}

#if DEBUG
#Preview {
    ContentView()
        .brainClient(PreviewBrainClient())
}
#endif

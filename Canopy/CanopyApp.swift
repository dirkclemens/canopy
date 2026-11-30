import AboutKit
import SwiftUI

@main
struct CanopyApp: App {
    /// Saved connections are shared by all windows.
    @State private var store = ConnectionStore()

    init() {
        // No network calls while the app hosts unit tests.
        if ProcessInfo.processInfo.environment["XCTestConfigurationFilePath"] == nil {
            UpdateChecker.checkForUpdate()
        }
    }

    var body: some Scene {
        // Every window (⌘N) gets its own MQTT connection.
        WindowGroup("Canopy", id: "main") {
            WindowRoot()
                .environment(store)
                .frame(minWidth: 900, minHeight: 560)
                .windowFrameAutosave("MainWindow")
        }
        .windowStyle(.titleBar)
        .commands {
            CommandGroup(replacing: .newItem) {
                NewWindowButton()
            }
            AboutCommands(configuration: .canopy)
        }

        AboutWindow(configuration: .canopy)
    }
}

/// Owns the per-window connection service.
private struct WindowRoot: View {
    @State private var service = MQTTClientService()

    var body: some View {
        ContentView()
            .environment(service)
            .onDisappear { service.disconnect() }
    }
}

private struct NewWindowButton: View {
    @Environment(\.openWindow) private var openWindow

    var body: some View {
        Button("Neues Fenster") { openWindow(id: "main") }
            .keyboardShortcut("n")
    }
}

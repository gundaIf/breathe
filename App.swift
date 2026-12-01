import SwiftUI

import AppKit

/// Closing the window quits: the app is one window and its sound, and there is
/// nothing to come back to in the Dock.
final class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool { true }
}

@main
struct BreatheApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var delegate

    // `Window`, not `WindowGroup`: there is one soundscape, so there must be one
    // breath. A second window (Cmd-N) would reset the shared audio and fight the
    // first over pause and stop.
    var body: some Scene {
        Window("Breathe", id: "main") {
            ContentView()
                .frame(minWidth: 460, minHeight: 640)
                .background(WindowConfigurator())
        }
        .windowStyle(.hiddenTitleBar)
        .windowResizability(.contentSize)
        .defaultSize(width: 540, height: 760)
    }
}

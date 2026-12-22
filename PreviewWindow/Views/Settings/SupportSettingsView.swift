import Defaults
import SwiftUI

struct SupportSettingsView: View {
    @StateObject private var permissionsChecker = PermissionsChecker()

    var body: some View {
        SettingsFormView {
            permissionsSection
            diagnosticsSection
            acknowledgmentsSection
        }
    }

    // MARK: - Permissions Section

    private var permissionsSection: some View {
        SettingsSection("Permissions", footer: "Changes to permissions require an app restart to take effect.") {
            PermissionRow(
                title: SystemPreferencesHelper.accessibilityName,
                description: "Required for dock hover detection and window switcher hotkeys",
                icon: "accessibility",
                isGranted: permissionsChecker.accessibilityPermission,
                action: { SystemPreferencesHelper.openAccessibilityPreferences() }
            )
            .settingsSearchTarget("support.accessibility")

            PermissionRow(
                title: SystemPreferencesHelper.screenRecordingName,
                description: "Required for capturing window previews. Without this, only compact list view is available.",
                icon: "record.circle",
                isGranted: permissionsChecker.screenRecordingPermission,
                action: { SystemPreferencesHelper.openScreenRecordingPreferences() }
            )
            .settingsSearchTarget("support.screenRecording")
        }
    }

    private var diagnosticsSection: some View {
        SettingsSection("Diagnostics", footer: "Logs stay on this Mac.") {
            DebugLoggingRow()
                .settingsSearchTarget("support.debugLogging")
        }
    }

    // MARK: - Acknowledgments Section

    @State private var showingLicenses = false

    private var acknowledgmentsSection: some View {
        SettingsSection("Legal") {
            Button("Open-Source Licenses") { showingLicenses = true }
                .buttonStyle(.settings)
                .sheet(isPresented: $showingLicenses) { LicensesView() }
        }
    }
}

// MARK: - Helper Views

private struct PermissionRow: View {
    let title: String
    let description: LocalizedStringKey
    let icon: String
    let isGranted: Bool
    let action: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            SettingsIcon(systemName: icon, color: isGranted ? .green : .orange)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.body)
                Text(description)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            HStack(spacing: 8) {
                Image(systemName: isGranted ? "checkmark.circle.fill" : "xmark.circle.fill")
                    .foregroundStyle(isGranted ? .green : .red)
                    .font(.callout)

                if !isGranted {
                    Button("Grant") {
                        action()
                    }
                    .buttonStyle(.settings)
                }
            }
        }
        .padding(.vertical, 2)
    }
}

private struct DebugLoggingRow: View {
    @Default(.debugMode) var debugMode

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 12) {
                SettingsIcon(systemName: "ant.fill", color: .orange)

                VStack(alignment: .leading, spacing: 2) {
                    Text("Debug Logging")
                        .font(.body)
                    Text("Capture performance metrics for troubleshooting")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Toggle("", isOn: $debugMode)
                    .labelsHidden()
            }

            if debugMode {
                HStack(spacing: 12) {
                    Button("Export Logs") {
                        if let url = DebugLogger.exportLogs() {
                            NSWorkspace.shared.activateFileViewerSelecting([url])
                        }
                    }
                    .buttonStyle(.settings)

                    Button("Clear Logs") {
                        DebugLogger.clearLogs()
                    }
                    .buttonStyle(.settings)
                }
                .padding(.leading, 40)
            }
        }
    }
}


private struct LicensesView: View {
    @Environment(\.dismiss) private var dismiss

    private static let notice = """
    PreviewWindow
    Modifications copyright (C) 2026 Vishwjeet Kumar.
    
    PreviewWindow is a modified version (22 December 2026) of DockDoor,
    copyright (C) Ethan Bills and contributors: https://github.com/ejbills/DockDoor
    
    This program is free software under the GNU General Public License, version 3.
    It comes with ABSOLUTELY NO WARRANTY. You may redistribute it under that
    licence; the full text is in the LICENSE file shipped with the app.
    Source code: https://github.com/Vishwjeet9097/glasspeek
    
    FluidGradient components, from https://github.com/Cindori/FluidGradient (MIT License).
    """

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(verbatim: Self.notice)
                .font(.callout)
                .textSelection(.enabled)
            HStack {
                Spacer()
                Button("Done") { dismiss() }
            }
        }
        .padding(20)
        .frame(width: 480)
    }
}

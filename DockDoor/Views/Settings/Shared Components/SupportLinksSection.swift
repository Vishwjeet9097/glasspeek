import SwiftUI

struct SupportLinksSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            SettingsLinkRow(
                title: "Support the original DockDoor project",
                description: "GlassPeek is built on DockDoor. Donations go to its authors.",
                icon: "heart.fill",
                iconColor: .pink,
                destination: Links.donate
            )

            Divider().padding(.leading, 40)

            SettingsLinkRow(
                title: "Original Source Code",
                description: "DockDoor on GitHub, licensed GPL-3.0",
                icon: "chevron.left.forwardslash.chevron.right",
                iconColor: .purple,
                destination: Links.repository
            )
        }
    }
}

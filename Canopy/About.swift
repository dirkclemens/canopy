import AboutKit
import SwiftUI

extension AboutConfiguration {
    /// Contents of the “Über Canopy” window (AboutKit).
    static let canopy = AboutConfiguration(
        tagline: "Nativer MQTT-Client für den Mac – alle Topics als Baum, Payloads in jedem Format.",
        links: [
            .sourceCode(URL(string: "https://github.com/dirkclemens/canopy")!),
            .website(URL(string: "https://www.adcore.de/public/Canopy/landing.html")!),
            .feedback(URL(string: "https://github.com/dirkclemens/canopy/issues")!)
        ],
        credits: [
            AboutCredit(name: "CocoaMQTT", version: "2.4",
                        license: "Eclipse Public License 1.0 / Eclipse Distribution License 1.0",
                        url: URL(string: "https://github.com/emqx/CocoaMQTT")),
            AboutCredit(name: "Starscream", version: "4.0",
                        license: "Apache License 2.0",
                        url: URL(string: "https://github.com/daltoniam/Starscream")),
            AboutCredit(name: "MqttCocoaAsyncSocket", version: "1.0",
                        license: "Gemeinfrei (Public Domain)",
                        url: URL(string: "https://github.com/leeway1208/MqttCocoaAsyncSocket"))
        ],
        license: "PolyForm Noncommercial 1.0.0",
        publisher: "adcore.de",
        accentColor: Color(red: 0.16, green: 0.78, blue: 0.71),   // teal of the app icon
        copyright: "© 2026 Dirk Clemens",
        language: "de"
    )
}

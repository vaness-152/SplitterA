//
//  SettingView.swift
//  SplitterA
//
//  Created by SHIN MIN  on 15/12/2025.
//

import Foundation
import SwiftUI

struct SettingsView: View {
    var body: some View {
        Form {
            Section(header: Text("About")) {
                Text("Bill Splitter")
                Text("Version 1.0")
                Text("Made by Vanessa 💖")
            }

            Section(header: Text("Support")) {
                Link("Contact Support",
                     destination: URL(string: "mailto:support@example.com")!)
            }
        }
        .navigationTitle("Settings")
    }
}

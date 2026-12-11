//
//  LockScreenLiveActivityOverlayView.swift
//  DynamicNotch
//
//  Created by Евгений Петрукович on 8/18/26.
//

import SwiftUI

struct LockScreenNotchOverlayView: View {
    @ObservedObject var notchViewModel: NotchViewModel
    @ObservedObject var settingsViewModel: SettingsViewModel
    @ObservedObject var animator: LockScreenLiveActivityAnimator
    
    var body: some View {
        NotchInteractiveBodyView(
            notchViewModel: notchViewModel,
            settingsViewModel: settingsViewModel,
            // The lock screen panel never reports itself as key, and glass only stays clear in a key window.
            usesGlass: false
        )
        .environment(\.notchScale, notchViewModel.notchModel.scale)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }
}

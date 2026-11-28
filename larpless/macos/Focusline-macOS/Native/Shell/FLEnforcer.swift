import AppKit
import Foundation

/// JS module FLEnforcer (CONTRACTS.md §2). Force-closes a distracting app.
/// Never closes LarpLess itself — JS already guards that, this is a second guard.
@objc(FLEnforcer)
final class FLEnforcer: NSObject {
  @objc static func requiresMainQueueSetup() -> Bool { false }

  @objc func closeDistractingApp(_ appName: String, resolve: @escaping RCTPromiseResolveBlock,
                                 reject: @escaping RCTPromiseRejectBlock) {
    let lower = appName.lowercased()
    guard !lower.contains("larpless") && !lower.contains("larp less") else {
      resolve(nil)
      return
    }
    DispatchQueue.main.async {
      let apps = NSWorkspace.shared.runningApplications
      let match = apps.first { app in
        guard let name = app.localizedName else { return false }
        return name.lowercased() == lower || name.lowercased().contains(lower)
      }
      _ = match?.terminate()
      resolve(nil)
    }
  }
}

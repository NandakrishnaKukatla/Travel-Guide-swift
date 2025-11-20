//
//  TravelguideApp.swift
//  Travelguide
//
//  Created by Nxtwave on 20/11/25.
//

import SwiftUI

@main
struct TravelguideApp: App {
    var body: some Scene {
        WindowGroup {
            Sigin_view()
        }
    }
}

extension UIApplication {
  static var topViewController: UIViewController? {
    guard let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
          let root = scene.windows.first(where: { $0.isKeyWindow })?.rootViewController
    else { return nil }
    var top = root
    while let presented = top.presentedViewController {
      top = presented
    }
    return top
  }
}

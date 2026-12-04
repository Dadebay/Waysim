import Flutter
import UIKit
import UserNotifications

class SceneDelegate: FlutterSceneDelegate {

  // Push payloads can set the red badge on the app icon, and nothing else
  // ever lowers it. Opening the app means the user has seen the news, so
  // clear the badge and the delivered notifications each time it comes front.
  override func sceneDidBecomeActive(_ scene: UIScene) {
    super.sceneDidBecomeActive(scene)
    if #available(iOS 16.0, *) {
      UNUserNotificationCenter.current().setBadgeCount(0)
    } else {
      UIApplication.shared.applicationIconBadgeNumber = 0
    }
    UNUserNotificationCenter.current().removeAllDeliveredNotifications()
  }
}

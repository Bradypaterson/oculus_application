import CoreLocation
import Flutter
import MapKit
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Shows job notifications while the app is open, and handles taps on them.
    UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "OculusMaps") {
      OculusMaps.register(with: registrar)
    }
  }
}

/// Apple Maps for the job page (lib/features/jobs/job_contact_card.dart).
enum OculusMaps {
  static func register(with registrar: FlutterPluginRegistrar) {
    registrar.register(JobMapFactory(), withId: "oculus/map")

    let channel = FlutterMethodChannel(
      name: "oculus/maps", binaryMessenger: registrar.messenger())
    channel.setMethodCallHandler { call, result in
      guard call.method == "locate", let address = call.arguments as? String else {
        result(FlutterMethodNotImplemented)
        return
      }
      // A new one each time: one lookup would cancel another that is running.
      let geocoder = CLGeocoder()
      geocoder.geocodeAddressString(address) { places, _ in
        _ = geocoder  // Kept until it answers.
        // Only a street-level match: a town would put the pin in the wrong place.
        guard let place = places?.first, place.thoroughfare != nil,
          let spot = place.location?.coordinate
        else {
          result(nil)
          return
        }
        result([spot.latitude, spot.longitude])
      }
    }
  }
}

class JobMapFactory: NSObject, FlutterPlatformViewFactory {
  func create(
    withFrame frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?
  ) -> FlutterPlatformView {
    return JobMap(frame: frame, options: args as? [String: Any] ?? [:])
  }

  func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
    return FlutterStandardMessageCodec.sharedInstance()
  }
}

class JobMap: NSObject, FlutterPlatformView {
  private let map: MKMapView

  init(frame: CGRect, options: [String: Any]) {
    map = MKMapView(frame: frame)
    super.init()

    let moves = options["moves"] as? Bool ?? false
    map.isScrollEnabled = moves
    map.isZoomEnabled = moves
    map.isRotateEnabled = moves
    map.isPitchEnabled = false
    map.overrideUserInterfaceStyle = (options["dark"] as? Bool ?? false) ? .dark : .light

    if let latitude = options["latitude"] as? Double,
      let longitude = options["longitude"] as? Double
    {
      let pin = MKPointAnnotation()
      pin.coordinate = CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
      map.addAnnotation(pin)
      map.setRegion(
        MKCoordinateRegion(
          center: pin.coordinate, latitudinalMeters: 700, longitudinalMeters: 700),
        animated: false)
    }
  }

  func view() -> UIView {
    return map
  }
}

import Flutter
import UIKit
import Tapp

public class ComTappSoPlugin: NSObject, FlutterPlugin {

  private var methodChannel: FlutterMethodChannel!
  private var eventChannel: FlutterEventChannel!
  private var eventSink: FlutterEventSink?

  // MARK: - Registration

  public static func register(with registrar: FlutterPluginRegistrar) {
    let instance = ComTappSoPlugin()

    // Method channel
    instance.methodChannel = FlutterMethodChannel(
      name: "com.tapp.so/methods",
      binaryMessenger: registrar.messenger()
    )
    registrar.addMethodCallDelegate(instance, channel: instance.methodChannel)

    // Event channel for deferred-link callbacks
    instance.eventChannel = FlutterEventChannel(
      name: "com.tapp.so/events",
      binaryMessenger: registrar.messenger()
    )
    instance.eventChannel.setStreamHandler(instance)
  }

  // MARK: - MethodChannel

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    let args = call.arguments as? [String: Any]

    switch call.method {
        
    // ---- Core SDK ----
    case "getPlatformVersion":
      result("iOS \(UIDevice.current.systemVersion)")

    case "initialize":
      guard
        let auth      = args?["authToken"]   as? String,
        let envStr    = args?["environment"] as? String,
        let tappToken = args?["tappToken"]   as? String
      else {
        result(FlutterError(code: "BAD_ARGS", message: "Missing initialize args", details: nil))
        return
      }
      let bundleID = Bundle.main.bundleIdentifier ?? ""
      let config = TappConfiguration(
        authToken: auth,
        env: envStr,
        tappToken: tappToken,
        affiliateName: "tapp",    
        bundleID: bundleID
      )
      Tapp.start(config: config, delegate: self)
      result(nil)

    case "shouldProcess":
      guard
        let link = args?["deepLink"] as? String,
        let url  = URL(string: link)
      else {
        result(FlutterError(code: "BAD_ARGS", message: "Expected deepLink string", details: nil))
        return
      }
      result(Tapp.shouldProcess(url: url))

    case "generateUrl":
      guard let influencer = args?["influencer"] as? String else {
        result(FlutterError(code: "BAD_ARGS", message: "Missing influencer", details: nil))
        return
      }
      let adGroup  = args?["adGroup"]  as? String
      let creative = args?["creative"] as? String
      let data     = args?["data"]     as? [String: String]
      let urlConfig = AffiliateURLConfiguration(
        influencer: influencer,
        adgroup: adGroup,
        creative: creative,
        data: data
      )
      Tapp.url(config: urlConfig) { response, error in
        if let err = error {
          result(FlutterError(code: "URL_ERROR", message: err.localizedDescription, details: nil))
        } else if let resp = response {
          result(resp.url.absoluteString)
        } else {
          result(FlutterError(code: "URL_ERROR", message: "Unexpected nil response", details: nil))
        }
      }

    case "handleTappEvent":
      guard let action = args?["eventAction"] as? String else {
        result(FlutterError(code: "BAD_ARGS", message: "Missing eventAction", details: nil))
        return
      }
      let metadata = args?["metadata"] as? [String: Any]
      let event = TappEvent(eventActionName: action, metadata: metadata)
      Tapp.handleTappEvent(event: event)
      result(nil)

    case "fetchLinkData":
      guard
        let link = args?["deepLink"] as? String,
        let url  = URL(string: link)
      else {
        result(FlutterError(code: "BAD_ARGS", message: "Expected deepLink", details: nil))
        return
      }
      Tapp.fetchLinkData(for: url) { data, error in
        if let err = error {
          result([
            "error": true,
            "message": err.localizedDescription
          ])
        } else if let d = data {
          result([
            "error": false,
            "message": "",
            "tappUrl": d.tappURL.absoluteString,
            "attrTappUrl": d.attributedTappURL.absoluteString,
            "influencer": d.influencer,
            "isFirstSession": d.isFirstSession,
            "data": d.data ?? [:]
          ])
        } else {
          result([
            "error": true,
            "message": "Unknown error"
          ])
        }
      }

    case "fetchOriginLinkData":
      Tapp.fetchOriginLinkData { data, error in
        if let err = error {
          result([
            "error": true,
            "message": err.localizedDescription
          ])
        } else if let d = data {
          result([
            "error": false,
            "message": "",
            "tappUrl": d.tappURL.absoluteString,
            "attrTappUrl": d.attributedTappURL.absoluteString,
            "influencer": d.influencer,
            "isFirstSession": d.isFirstSession,
            "data": d.data ?? [:]
          ])
        } else {
          result([
            "error": true,
            "message": "Unknown error"
          ])
        }
      }

    default:
      result(FlutterMethodNotImplemented)
    }
  }
}

// MARK: - EventChannel
extension ComTappSoPlugin: FlutterStreamHandler {
  public func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
    self.eventSink = events
    return nil
  }
  public func onCancel(withArguments arguments: Any?) -> FlutterError? {
    self.eventSink = nil
    return nil
  }
}

// MARK: - TappDelegate
extension ComTappSoPlugin: TappDelegate {
  // Called when a deferred deep link is opened
  public func didOpenApplication(with data: TappDeferredLinkData) {
    guard let sink = self.eventSink else { return }
    let map: [String:Any] = [
      "type": "onDeferredLinkReceived",
      "error": false,
      "message": "",
      "tappUrl": data.tappURL.absoluteString,
      "attrTappUrl": data.attributedTappURL.absoluteString,
      "influencer": data.influencer,
      "isFirstSession": data.isFirstSession,
      "data": data.data ?? [:]
    ]
    sink(map)
  }

  // Called when resolving the deferred URL fails
  public func didFailResolvingURL(url: URL, error: Error) {
    guard let sink = self.eventSink else { return }
    let map: [String:Any] = [
      "type": "onDidFailResolvingURL",
      "url": url.absoluteString,
      "error": error.localizedDescription
    ]
    sink(map)
  }
}

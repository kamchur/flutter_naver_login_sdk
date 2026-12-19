import Flutter
import UIKit
import NidThirdPartyLogin

public class NaverLoginSdkPlugin: NSObject, FlutterPlugin, FlutterStreamHandler {
    var sink: FlutterEventSink?
    var isInitialized: Bool = false

    /// Register iOS Plugin Instance
    public static func register(with registrar: FlutterPluginRegistrar) {
        let methodChannel = FlutterMethodChannel(
            name: NaverLoginSdkConstant.channelNameMethod,
            binaryMessenger: registrar.messenger()
        )
        let eventChannel = FlutterEventChannel(
            name: NaverLoginSdkConstant.channelNameEvent,
            binaryMessenger: registrar.messenger()
        )

        let instance = NaverLoginSdkPlugin()
        eventChannel.setStreamHandler(instance)

        registrar.addApplicationDelegate(instance)
        registrar.addMethodCallDelegate(instance, channel: methodChannel)
    }

    /// Connect Delegate
    public func application(
        _ application: UIApplication,
        open url: URL,
        options: [UIApplication.OpenURLOptionsKey: Any] = [:]
    ) -> Bool {
        guard isInitialized else {
            return false
        }
        return NidOAuth.shared.handleURL(url)
    }

    /// MethodChannel Handler
    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case NaverLoginSdkConstant.Key.initialize:
            DispatchQueue.main.async {
                self.initialize(args: call.arguments as? [String: String], result: result)
            }

        case NaverLoginSdkConstant.Key.authenticate:
            DispatchQueue.main.async {
                self.authenticate(result: result)
            }

        case NaverLoginSdkConstant.Key.logout:
            DispatchQueue.main.async {
                self.logout(result: result)
            }

        case NaverLoginSdkConstant.Key.release:
            DispatchQueue.main.async {
                self.release(result: result)
            }

        case NaverLoginSdkConstant.Key.profile:
            DispatchQueue.main.async {
                self.profile(result: result)
            }

        case NaverLoginSdkConstant.Key.refresh:
            DispatchQueue.main.async {
                self.refresh(result: result)
            }

        case NaverLoginSdkConstant.Key.version:
            result(self.getVersion())

        case NaverLoginSdkConstant.Key.tokenType:
            result(self.getTokenType())

        case NaverLoginSdkConstant.Key.expireAt:
            let seconds = self.getExpireAt().map { Int($0.timeIntervalSince1970) } ?? 0
            result(seconds)

        case NaverLoginSdkConstant.Key.acessToken:
            result(self.getAccessToken())

        case NaverLoginSdkConstant.Key.refreshToken:
            result(self.getRefreshToken())

        default:
            result(FlutterMethodNotImplemented)
        }
    }

    public func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
        self.sink = events
        return nil
    }

    public func onCancel(withArguments arguments: Any?) -> FlutterError? {
        self.sink = nil
        return nil
    }
}

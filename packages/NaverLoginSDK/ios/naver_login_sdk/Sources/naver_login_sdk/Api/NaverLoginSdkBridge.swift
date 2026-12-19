//
//  NaverLoginSdkBridge.swift
//  naver_login_sdk
//
//  Created by Lagerstroemia-Indica on 11/18/24.
//

import Flutter
import Foundation
import NidThirdPartyLogin

extension NaverLoginSdkPlugin: NaverLoginSdkProtocol {
    func initialize(args arguments: [String: String]?, result: @escaping FlutterResult) {
        guard let arguments,
              let urlScheme = arguments[NaverLoginSdkConstant.Value.urlScheme],
              let clientId = arguments[NaverLoginSdkConstant.Value.clientId],
              let clientSecret = arguments[NaverLoginSdkConstant.Value.clientSecret],
              let clientName = arguments[NaverLoginSdkConstant.Value.clientName] else {
            result(false)
            return
        }

        if !isInitialized {
            NidOAuth.shared.initialize(
                appName: clientName,
                clientId: clientId,
                clientSecret: clientSecret,
                urlScheme: urlScheme
            )
            NidOAuth.shared.setLoginBehavior(.appPreferredWithInAppBrowserFallback)
            isInitialized = true
        }

        result(true)
    }

    func authenticate(result: @escaping FlutterResult) {
        guard isInitialized else {
            emitFailure(code: "INITIALIZE_NOT_CALLED", message: "NidOAuth.initialize() must be called first.")
            result(false)
            return
        }

        NidOAuth.shared.requestLogin { [weak self] loginResult in
            DispatchQueue.main.async {
                guard let self else {
                    result(false)
                    return
                }
                switch loginResult {
                case .success:
                    self.emitSuccess(nil)
                    result(true)
                case .failure(let error):
                    let (code, message) = self.nidErrorInfo(error)
                    self.emitFailure(code: code, message: message)
                    result(false)
                }
            }
        }
    }

    func refresh(result: @escaping FlutterResult) {
        guard isInitialized else {
            emitFailure(code: "INITIALIZE_NOT_CALLED", message: "NidOAuth.initialize() must be called first.")
            result(nil)
            return
        }

        guard NidOAuth.shared.refreshToken != nil else {
            emitFailure(code: "PARAMETERNOTSET", message: "Refresh token is not available.")
            result(nil)
            return
        }

        NidOAuth.shared.requestLogin { [weak self] loginResult in
            DispatchQueue.main.async {
                guard let self else {
                    result(nil)
                    return
                }
                switch loginResult {
                case .success:
                    self.emitSuccess(nil)
                    result(nil)
                case .failure(let error):
                    let (code, message) = self.nidErrorInfo(error)
                    self.emitFailure(code: code, message: message)
                    result(nil)
                }
            }
        }
    }

    func logout(result: @escaping FlutterResult) {
        if isInitialized {
            NidOAuth.shared.logout()
        }
        emitSuccess(nil)
        result(true)
    }

    func release(result: @escaping FlutterResult) {
        guard isInitialized else {
            emitFailure(code: "INITIALIZE_NOT_CALLED", message: "NidOAuth.initialize() must be called first.")
            result(false)
            return
        }

        NidOAuth.shared.disconnect { [weak self] disconnectResult in
            DispatchQueue.main.async {
                guard let self else {
                    result(false)
                    return
                }
                switch disconnectResult {
                case .success:
                    self.emitSuccess(nil)
                    result(true)
                case .failure(let error):
                    let (code, message) = self.nidErrorInfo(error)
                    self.emitFailure(code: code, message: message)
                    result(false)
                }
            }
        }
    }

    func profile(result: @escaping FlutterResult) {
        guard isInitialized,
              let accessToken = NidOAuth.shared.accessToken,
              !accessToken.isExpired else {
            emitFailure(code: "401", message: "Unauthorized")
            result(nil)
            return
        }

        NidOAuth.shared.getUserProfile(accessToken: accessToken.tokenString) { [weak self] profileResult in
            DispatchQueue.main.async {
                guard let self else {
                    result(nil)
                    return
                }
                switch profileResult {
                case .success(let profileMap):
                    let normalized = self.normalizeProfileKeys(profileMap)
                    do {
                        let jsonData = try JSONSerialization.data(
                            withJSONObject: normalized,
                            options: [.prettyPrinted]
                        )
                        if let jsonString = String(data: jsonData, encoding: .utf8) {
                            self.emitSuccess(["00", "success", jsonString])
                            result(jsonString)
                        } else {
                            self.emitFailure(code: "201", message: "Failed to encode profile JSON.")
                            result(nil)
                        }
                    } catch {
                        self.emitFailure(code: "201", message: error.localizedDescription)
                        result(nil)
                    }
                case .failure(let error):
                    let (code, message) = self.nidErrorInfo(error)
                    self.emitFailure(code: code, message: message)
                    result(nil)
                }
            }
        }
    }

    func getVersion() -> String {
        return NidSDKVersion.current
    }

    func getTokenType() -> String? {
        guard isInitialized, NidOAuth.shared.accessToken != nil else {
            return nil
        }
        return "Bearer"
    }

    func getAccessToken() -> String? {
        guard isInitialized else {
            return nil
        }
        return NidOAuth.shared.accessToken?.tokenString
    }

    func getRefreshToken() -> String? {
        guard isInitialized else {
            return nil
        }
        return NidOAuth.shared.refreshToken?.tokenString
    }

    func getExpireAt() -> Date? {
        guard isInitialized else {
            return nil
        }
        return NidOAuth.shared.accessToken?.expiresAt
    }

    // MARK: - Helpers

    private func emitSuccess(_ payload: Any?) {
        sink?([NaverLoginSdkConstant.Key.NaverLoginEventCallback.onSuccess: payload])
    }

    private func emitFailure(code: String, message: String) {
        sink?([NaverLoginSdkConstant.Key.NaverLoginEventCallback.onFailure: [code, message]])
    }

    private func normalizeProfileKeys(_ raw: [String: String]) -> [String: String] {
        var normalized: [String: String] = [:]
        for (key, value) in raw {
            switch key {
            case "profile_image":
                normalized["profileImage"] = value
            case "enc_id":
                normalized["encId"] = value
            default:
                normalized[key] = value
            }
        }
        return normalized
    }

    private func nidErrorInfo(_ error: NidError) -> (code: String, message: String) {
        switch error {
        case .clientError(let detail):
            let code: String
            switch detail {
            case .initalizeNotCalled:
                code = "INITIALIZE_NOT_CALLED"
            case .multipleInitalizationAttempt:
                code = "MULTIPLE_INITIALIZATION_ATTEMPT"
            case .missingClientConfiguration:
                code = "MISSING_CLIENT_CONFIGURATION"
            case .invalidClientConfigurationFormat:
                code = "INVALID_CLIENT_CONFIGURATION_FORMAT"
            case .canceledByUser:
                code = "CANCELBYUSER"
            case .unsupportedResponseType:
                code = "UNSUPPORTED_RESPONSE_TYPE"
            case .naverAppNotInstalled:
                code = "NAVERAPPNOTINSTALLED"
            case .presentationAnchorNotFound:
                code = "PRESENTATION_ANCHOR_NOT_FOUND"
            }
            return (code, detail.errorDescription ?? error.localizedDescription)

        case .serverError(let detail):
            switch detail {
            case .authError(let errorCode, let errorDescription):
                return (errorCode, errorDescription ?? error.localizedDescription)
            case .invalidState:
                return ("INVALID_STATE", error.localizedDescription)
            case .invalidURLResponse:
                return ("INVALID_URL_RESPONSE", error.localizedDescription)
            case .invalidResponseFormat:
                return ("INVALID_RESPONSE_FORMAT", error.localizedDescription)
            case .networkError(let underlyingError):
                let code = (underlyingError as NSError?).map { String($0.code) } ?? "NETWORK_ERROR"
                return (code, error.localizedDescription)
            case .webAuthenticationInternalError(let underlyingError):
                let code = (underlyingError as NSError?).map { String($0.code) } ?? "WEB_AUTH_ERROR"
                return (code, error.localizedDescription)
            }
        }
    }
}

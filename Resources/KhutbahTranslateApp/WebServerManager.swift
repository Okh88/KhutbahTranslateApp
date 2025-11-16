//
//  WebServerManager.swift
//  KhutbahTranslateApp
//
//  Created by Malmö Yrkehögskolan on 2025-11-06.
//

import Foundation
import GCDWebServers
import Networkfinal
class WebServerManager: ObservableObject { private let server = GCDWebServer() @Published private(set)
    var baseURL: String?
    
    func start(store: TranslatedPageStore) {
        guard server.isRunning == false else {
            baseURL = makeBaseURL(port: UInt(server.port))
            return
        }
        
        server.addHandler(forMethod: "GET", path: "/", request: GCDWebServerRequest.self) { _ in
            let html = """
            <!doctype html><html><body style='font-family: -apple-system; padding: 24px'>
            <h2>Khutbah Pages</h2>
            <ul>
              <li><a href='/ar.html'>Arabic</a></li>
              <li><a href='/en.html'>English</a></li>
              <li><a href='/sv.html'>Swedish</a></li>
            </ul>
            </body></html>
            """
            return GCDWebServerDataResponse(html: html)
        }
        
        [("ar", "/ar.html"), ("en", "/en.html"), ("sv", "/sv.html")].forEach { lang, path in
            server.addHandler(forMethod: "GET", path: path, request: GCDWebServerRequest.self) { _ in
                let html = store.html(for: lang)
                return GCDWebServerDataResponse(html: html)
            }
        }
        
        var options: [String: Any] = [
            GCDWebServerOption_Port: 8080,
            GCDWebServerOption_BindToLocalhost: false,
            GCDWebServerOption_AutomaticallySuspendInBackground: false
        ]
        
        do {
            try server.start(options: options)
            baseURL = makeBaseURL(port: UInt(server.port))
            print("Web server started at \(baseURL ?? "n/a")")
        } catch {
            print("Web server error: \(error)")
        }
    }
    
    private func makeBaseURL(port: UInt) -> String? {
        guard let ip = WifiIPAddress.getIPv4Address() else { return nil }
        return "http://\(ip):\(port)"
    }
}
fileprivate enum WifiIPAddress { static func getIPv4Address() -> String? { // Lightweight best-effort IPv4 fetch var addr: String? var ifaddr: UnsafeMutablePointer<ifaddrs>? if getifaddrs(&ifaddr) == 0 { var ptr = ifaddr while ptr != nil { defer { ptr = ptr?.pointee.ifa_next } let interface = ptr!.pointee let addrFamily = interface.ifa_addr.pointee.sa_family if addrFamily == UInt8(AF_INET) { let name = String(cString: interface.ifa_name) // "en0" is Wi-Fi on iOS if name == "en0" { var hostname = [CChar](repeating: 0, count: Int(NI_MAXHOST)) getnameinfo(interface.ifa_addr, socklen_t(interface.ifa_addr.pointee.sa_len), &hostname, socklen_t(hostname.count), nil, 0, NI_NUMERICHOST) addr = String(cString: hostname) break } } } freeifaddrs(ifaddr) } return addr } }

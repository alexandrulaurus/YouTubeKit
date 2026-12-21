//
//  RedirectLimitDelegate.swift
//  YouTubeKit
//
//  Created by Alexandru Laurus on 20/12/2026.
//

import Foundation
import OSLog

public final class RedirectLimitDelegate: NSObject, URLSessionTaskDelegate, @unchecked Sendable {
    private let maxRedirects: Int
    private let lock = NSLock()

    private var redirectCount = 0
    private var exceededRedirectURL: URL?

    init(maxRedirects: Int = 3) {
        self.maxRedirects = maxRedirects
    }

    var rejectedRedirectURL: URL? {
        lock.lock()
        defer { lock.unlock() }
        return exceededRedirectURL
    }

    public func urlSession(
        _ session: URLSession,
        task: URLSessionTask,
        willPerformHTTPRedirection response: HTTPURLResponse,
        newRequest request: URLRequest,
        completionHandler: @escaping (URLRequest?) -> Void
    ) {
        lock.lock()

        if redirectCount < maxRedirects {
            redirectCount += 1
            lock.unlock()
            completionHandler(request)
        } else {
            exceededRedirectURL = request.url
            lock.unlock()
            completionHandler(nil)
        }
    }
}

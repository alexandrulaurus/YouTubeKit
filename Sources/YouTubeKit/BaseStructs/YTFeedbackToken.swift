//
//  YTFeedbackToken.swift
//  YouTubeKit
//
//  Created by Alexandru Laurus on 26/12/2026.
//

public struct FeedbackToken: Codable, Sendable, Hashable {
    /// token from from the feedback endpoint to remove from watch history,
    /// present when video is parsed from the History page
    public var removeFromWatchHistory: String?
}

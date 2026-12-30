//
//  YTFeedbackToken.swift
//  YouTubeKit
//
//  Created by Alexandru Laurus on 26/12/2026.
//

public struct FeedbackToken: Codable, Sendable, Hashable {
    /// token from the feedback endpoint to remove from watch history,
    /// present when video is parsed from the History page
    public var removeFromWatchHistory: String?
    /// token from the feedback endpoint to remove channel from recommendation algorithm
    /// present when video is parsed in the Home page
    public var doNotRecommendChannel: String?
    /// token from the feedback endpoint to remove video from recommendation algorithm
    /// present when video is parsed in the Home page
    public var notInterested: String?
}

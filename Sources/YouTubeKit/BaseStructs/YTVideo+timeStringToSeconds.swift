//
//  YTVideo+timeStringToSeconds.swift
//  YouTubeKit
//
//  Created by Antoine Bollengier on 02.01.2026.
//  Copyright © 2026 Antoine Bollengier (github.com/b5i). All rights reserved.
//  

import Foundation

public extension YTVideo {
    /// Converts a time string (e.g. "1:30") to seconds.
    /// - Parameter timeString: The time string to convert.
    /// - Returns: The time in seconds, or nil if the format is invalid.
    static func timeStringToSeconds(_ timeString: String) -> Int? {
        let components = timeString.split(separator: ":")

        guard (2...3).contains(components.count) else { return nil }

        let values = components.compactMap { Int($0) }
        guard values.count == components.count else { return nil }

        switch values.count {
        case 2:
            let (minutes, seconds) = (values[0], values[1])
            return minutes * 60 + seconds
        case 3:
            let (hours, minutes, seconds) = (values[0], values[1], values[2])
            return hours * 3600 + minutes * 60 + seconds
        default:
            return nil
        }
    }
}

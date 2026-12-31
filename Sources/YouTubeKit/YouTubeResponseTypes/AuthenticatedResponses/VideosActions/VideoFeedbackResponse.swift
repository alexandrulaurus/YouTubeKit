//
//  VideoFeedbackResponse.swift
//  YouTubeKit
//
//  Created by Alexandru Laurus on 31/12/2026.
//

import Foundation

public struct VideoFeedbackResponse: SimpleActionAuthenticatedResponse {
    public var success: Bool = false
    
    public var isDisconnected: Bool = true
    
    public static let headersType: HeaderTypes = .sendFeedbackHeaders
    
    public static let parametersValidationList: ValidationList = [.query: .existenceValidator]
    
    public static func decodeJSON(json: JSON) throws -> VideoFeedbackResponse {
        var toReturn = VideoFeedbackResponse()
        
        guard !(json["responseContext", "mainAppWebResponseContext", "loggedOut"].bool ?? true) else { return toReturn }
        
        toReturn.isDisconnected = false
        toReturn.success = json["feedbackResponses", 0, "isProcessed"].bool == true
        
        return toReturn
    }
}

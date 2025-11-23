//
//  Question.swift
//  SurveyApp
//
//  Created by Dan Danilescu on 06.12.2023.
//

import Foundation

struct Question: Codable, Sendable {
    let id: Int
    let question: String
}

//
//  Save.swift
//  git-stack save
//
//  Created by Zachary Drayer on 11/21/21.
//

import ArgumentParser
import Foundation

extension Stack {
	struct Save: ParsableCommand {
		static let configuration = CommandConfiguration(
			abstract: "Push all changes out to origin"
		)

		@Argument(help: "Where to push to")
		var origin: String = "origin"

		mutating func run() throws {
			print("destination \(origin)")
		}
	}
}

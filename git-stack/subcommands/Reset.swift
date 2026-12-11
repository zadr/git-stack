//
//  Reset.swift
//  git-stack reset
//
//  Created by Zachary Drayer on 11/21/21.
//

import ArgumentParser
import Foundation

extension Stack {
	struct Reset: ParsableCommand {
		static let configuration = CommandConfiguration(
			abstract: "Drops all local changes and replaces them with HEAD from remote"
		)

		@Argument(help: "Where to pull from")
		var origin: String = "origin"

		mutating func run() throws {
			print("destination \(origin)")
		}
	}
}

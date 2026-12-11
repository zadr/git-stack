//
//  Remove.swift
//  git-stack remove
//
//  Created by Zachary Drayer on 11/21/21.
//

import ArgumentParser
import Foundation

extension Stack {
	struct Remove: ParsableCommand {
		static let configuration = CommandConfiguration(
			abstract: "Removes commits from a branch"
		)

		@Argument(help: "How many commits to move")
		var count: Int

		@Argument(help: "Where to push to")
		var origin: String = "origin"

		@Flag(name: .shortAndLong, help: "Save changes to remote source after operation is completed.")
		var save: Bool = false

		mutating func run() throws {
			print("destination \(origin)")
		}
	}
}

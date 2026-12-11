//
//  Move.swift
//  git-stack move
//
//  Created by Zachary Drayer on 11/21/21.
//

import ArgumentParser
import Foundation

extension Stack {
	struct Move: ParsableCommand {
		static let configuration = CommandConfiguration(
			abstract: "Move commit(s) from one stack onto another"
		)

		@Argument(help: "How many commits to move")
		var count: Int

		@Argument(help: "Where commits move from")
		var source: String = ""

		@Argument(help: "Where commits should land")
		var destination: String = ""

		@Argument(help: "Where to push to")
		var origin: String = ""

		@Flag(name: .shortAndLong, help: "Save changes to remote source after operation is completed.")
		var save: Bool = false

		mutating func run() async throws {
			try await AtomicStagingOperation.run {
				// get sha's, and reverse the order of things
				_ = "git log --reverse --format=format:%H -n \(count)"

				// drop sha's from current branch

				// push sha's onto new branch
			}
		}
	}
}

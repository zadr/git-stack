//
//  Split.swift
//  git-stack split
//
//  Created by Zachary Drayer on 11/21/21.
//

import ArgumentParser
import Foundation

extension Stack {
	struct Split: ParsableCommand {
		static let configuration = CommandConfiguration(
			abstract: "Removes commit(s) from the current branch. Insert commit(s) into a new branch between the current branch and any downstream stacks"
		)

		@Argument(help: "How many commits back to split")
		var count: Int = 1

		@Argument(help: "New branch name")
		var onto: String

		@Argument(help: "Where to push to")
		var origin: String = "origin"

		@Flag(name: .shortAndLong, help: "Save changes to remote source after operation is completed.")
		var save: Bool = false

		mutating func run() throws {
			print("onto \(onto) count \(count)")
		}
	}
}

//
//  Delete.swift
//  git-stack delete <origin> [--save]
//
//  Created by Zachary Drayer on 11/21/21.
//

import ArgumentParser
import Foundation

extension Stack {
	struct Delete: ParsableCommand {
		static let configuration = CommandConfiguration(
			abstract: "Delete a stack, along with any downstream stacks"
		)

		@Argument(help: "Where to push to")
		var origin: String = "origin"

		@Flag(name: .shortAndLong, help: "Save changes to remote source after operation is completed.")
		var save: Bool = false

		mutating func run() throws {
			print("destination \(origin)")
		}
	}
}

//
//  Update.swift
//  git-stack update
//
//  Created by Zachary Drayer on 11/21/21.
//

import ArgumentParser
import Foundation

extension Stack {
	struct Update: ParsableCommand {
		static let configuration = CommandConfiguration(
			abstract: "Pulls changes from remote into local branches"
		)

		@Option(name: .shortAndLong, help: "What is the new stack called")
		var branch: String = "main"

		@Argument(help: "Where to push to")
		var origin: String = "origin"

		@Flag(name: .shortAndLong, help: "Save changes to remote source after operation is completed.")
		var save: Bool = false

		mutating func run() throws {
			print("onto \(origin) count \(branch)")
		}
	}
}

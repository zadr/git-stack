//
//  New.swift
//  git-stack new
//
//  Created by Zachary Drayer on 11/21/21.
//

import ArgumentParser
import Foundation

extension Stack {
	struct New: ParsableCommand {
		static let configuration = CommandConfiguration(
			abstract: "Start a new stack"
		)

		@Argument(help: "What is the new branch named")
		var name: String = ""

		@Argument(help: "Where to push to")
		var origin: String = "origin"

		@Flag(name: .shortAndLong, help: "Save changes to remote source after operation is completed.")
		var save: Bool = false

		mutating func run() async throws {
			print("git checkout --branch \(name)")

			if save {
				print("git push \(origin) \(name)")
			}
		}
	}
}

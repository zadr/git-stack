//
//  Track.swift
//  git-stack track <origin> [--message message] [--all] [--save] [--help]
//
//  Created by Zachary Drayer on 11/21/21.
//

import ArgumentParser
import Foundation

extension Stack {
	struct Track: ParsableCommand {
		static let configuration = CommandConfiguration(
			abstract: "Track new work on the current stack"
		)

		@Argument(help: "Where to save changes to")
		var destination: String = "origin"

		@Option(name: .shortAndLong, help: "Commit message")
		var message: String

		@Flag(name: .shortAndLong, help: "Add all files to the operation")
		var all: Bool = false

		@Flag(name: .shortAndLong, help: "Save changes to remote source after operation is completed.")
		var send: Bool = false

		mutating func run() throws {
			var command = "git commit"
			if all {
				command += " -a"
			}

			command += " -m \(message)"
			
			print(command)

			if send {
				command = "git push \(destination) -f"

				print(command)
			}

			// update all children
		}
	}
}

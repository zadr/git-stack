//
//  Replay.swift
//  git-stack squash
//
//  Created by Zachary Drayer on 11/21/21.
//

import ArgumentParser
import Foundation

extension Stack {
	struct Replay: ParsableCommand {
		enum OntoSet: String, CaseIterable, Decodable {
			case parent
			case children
			case drop
		}

		static let configuration = CommandConfiguration(
			abstract: "Removes commit(s) from the current branch, adding all commits to upstream or downstream branches"
		)

		@Argument(help: "Where to push to")
		var origin: String = "origin"

		@Option(name: .shortAndLong, help: "Where to send commits to. Choose from { parent, children }")
		var onto: String

		@Flag(name: .shortAndLong, help: "Save changes to remote source after operation is completed.")
		var save: Bool = false

		mutating func run() throws {
			guard let ontoSet = OntoSet(rawValue: onto) else {
				// show help
				return
			}
			print("save \(save) onto \(ontoSet)")
		}
	}
}

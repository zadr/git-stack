//
//  List.swift
//  git-stack list [--children] [--levels] [--help]
//
//  Created by Zachary Drayer on 11/21/21.
//

import ArgumentParser
import Foundation

extension Stack {
	struct List: ParsableCommand {
		static let configuration = CommandConfiguration(
			abstract: "List all known stacks"
		)

		@Flag(name: .shortAndLong, help: "Look for branches of branches that could be part current stack.")
		var children: Bool = false

		@Flag(name: .shortAndLong, help: "List upstream branches that we may have branched off while building the current stack.")
		var ancestors: Bool = false

		mutating func run() async throws {
			let treeDown = children ? try await Children.name() : nil
			let treeUp = ancestors ? try await Ancestor.name() : nil

			let shell = Shell()
			let result = try await shell.call("git branch")
			print("\(treeDown ?? []) \(treeUp ?? []) \(result)")
		}
	}
}

//
//  git-children.swift
//  git-stack
//
//  Created by Zachary Drayer on 11/22/21.
//

import Foundation

//  git-children:
//    for every commit between HEAD and parent:
//      git branch --contains, and add to a tree
//

enum Children {
	static func name(shell: Shell = Shell()) async throws -> [String] {
		let parent = try await Ancestor.name(shell: shell)

		// 1. find commits between HEAD and parent
		let (returnValue, commits, commitsError) = try await shell.call("git", "log", "--pretty=format:%H", "...\(parent)")
		guard returnValue == 0, let commits = commits else {
			if let commitsError = commitsError {
				throw commitsError
			}

			throw returnValue
		}

		let commitsList = commits.components(separatedBy: "\n")

		// 2. git branch --contains, and add to a tree

		return commitsList
	}
}

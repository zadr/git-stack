//
//  git-atomic-staging-operation.swift
//  git-stack
//
//  Created by Zachary Drayer on 11/22/21.
//

import Foundation

enum AtomicStagingOperation {
	static func run(shell: Shell = Shell(), _ block: () -> Void) async throws {
		// track staged changes
		//
		// list unstaged files: `git ls-files --others --exclude-standard`
		// list deleted files: `git ls-files --deleted --exclude-standard`
		// list modified files: `git ls-files --modified --exclude-standard`
		// todo: list staged changes in case file is only partially staged
		//

		// save any changes
		_ = try await shell.call("git stash save --include-untracked")

		block()

		do {
			// update all children branches
			for branch in try await Children.name() {
				_ = branch
			}
		} catch {

		}

		// restore any changes
		_ = try await shell.call("git stash pop")

		// restore staged changes to the same state
	}
}

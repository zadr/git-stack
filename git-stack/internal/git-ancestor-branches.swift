//
//  git-parent.swift
//  git-stack
//
//  Created by Zachary Drayer on 11/22/21.
//
//  Reference: https://stackoverflow.com/a/17843908
//

import Foundation

extension Int: Error {}
extension String: Error {}

enum Ancestor {
	static func name(shell: Shell = Shell(), branch: String? = nil) async throws -> [String] {

		//
		// 1. get branch overview
		// % git show-branch
		//
		// ! [a] a
		//  * [b] b
		//   ! [bb] bb
		//	! [c] c
		//	 ! [main] empty
		// -----
		//   +   [bb] bb
		//	+  [c] c
		//  *++  [b] b
		// +*++  [a] a
		// +*+++ [main] empty
		let (branchTreeValue, branchTree, branchTreeError) = try await shell.call("git", "show-branch")
		guard branchTreeValue == 0, var branchTree = branchTree else {
			if let branchTreeError = branchTreeError {
				throw branchTreeError
			}

			throw branchTreeValue
		}

		//
		// 2. mangle some names
		// % git show-branch  | sed "s/].*//"
		// ! [a
		//  * [b
		//   ! [bb
		//	! [c
		//	 ! [main
		// -----
		//   +   [bb
		//	+  [c
		//  *++  [b
		// +*++  [a
		// +*+++ [main
		branchTree = branchTree.replacingOccurrences(of: "] ", with: " ")

		//
		// 3. find branches in our tree (including current branch)
		// % git show-branch  | sed "s/].*//" | grep "\*"
		// * [b
		// *++  [b
		//+*++  [a
		//+*+++ [main
		var components = branchTree
			.components(separatedBy: "\n")
			.filter { $0.contains("*") }

		//
		// 4. remove current branch from list
		// % git show-branch  | sed "s/].*//" | grep "\*" | grep -v "$(git rev-parse --abbrev-ref HEAD)"
		// +*++  [a
		// +*+++ [main
		let head = try await CurrentBranch.name(shell: shell)
		components.removeAll { $0.hasSuffix(head) }

		//
		// 5. get first remaining result
		// % git show-branch  | sed "s/].*//" | grep "\*" | grep -v "$(git rev-parse --abbrev-ref HEAD)" | head -n1 \
		// +*++  [a
		guard let parent = components.first else {
			throw "No Available Ancestor"
		}

		//
		// 6. clean up output
		// % git show-branch  | sed "s/].*//" | grep "\*" | grep -v "$(git rev-parse --abbrev-ref HEAD)" | head -n1 | sed "s/^.*\[//"
		// a
		guard let trimmed = parent.components(separatedBy: "[").last else {
			throw "No Available Ancestor"
		}

		return try await Ancestor.name(shell: shell, branch: trimmed) + [trimmed]
	}
}

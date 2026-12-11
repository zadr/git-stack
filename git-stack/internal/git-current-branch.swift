//
//  git-current-branch.swift
//  git-stack
//
//  Created by z on 11/22/21.
//

import Foundation

enum CurrentBranch {
	static func name(shell: Shell = Shell()) async throws -> String {
		let (returnValue, output, error) = try await shell.call("git", "rev-parse", "--abbrev-ref", "HEAD")

		guard returnValue == 0, let output = output else {
			if let error = error {
				throw error
			}

			throw returnValue
		}

		return output
	}
}

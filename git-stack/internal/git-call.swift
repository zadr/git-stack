//
//  git-call.swift
//  git-stack
//
//  Created by Zachary Drayer on 11/22/21.
//

import Foundation

protocol CLI {
	func call(_ command: String...) async throws -> (returnValue: Int, standardOut: String?, standardError: String?)
}

struct Shell: CLI {
	func run(process: Process) async throws -> (returnValue: Int, standardOut: String?, standardError: String?) {
		let (_, stdout, stderr) = (Pipe(), Pipe(), Pipe())
		process.standardOutput = stdout
		process.standardError = stderr
		process.waitUntilExit()
		try process.run()

		let outString: String?
		if let outData = try stdout.fileHandleForReading.readToEnd() {
			outString = String(bytes: outData, encoding: .utf8) // shouldn't assume utf8…
		} else {
			outString = nil
		}

		let errString: String?
		if let errData = try stderr.fileHandleForReading.readToEnd() {
			errString = String(bytes: errData, encoding: .utf8) // shouldn't assume utf8…
		} else {
			errString = nil
		}

		return (Int(process.terminationStatus), outString, errString)
	}

	func call(_ command: String...) async throws -> (returnValue: Int, standardOut: String?, standardError: String?) {
		precondition(!command.isEmpty)

		print("in call…")
		let which = Process()
		which.arguments = ["which", command.first].compactMap { $0 }

		let whichResults = try await run(process: which)
		print(whichResults)

		guard let standardOut = whichResults.standardOut else {
			throw whichResults.standardError ?? whichResults.returnValue
		}

		let git = Process()
		git.executableURL = URL(fileURLWithPath: standardOut)
		git.arguments = Array(command.dropFirst())

		return try await run(process: git)
	}
}

//
//  Titles.swift
//  git-stack
//
//  Created by Zachary Drayer on 11/21/21.
//

import ArgumentParser
import Foundation

extension Stack {
	struct InformationTitle: ParsableCommand {
		static let configuration = CommandConfiguration(
			commandName: "\n  ---------------------- \n  | Stack Information    \n  ----------------------"
		)
	}
}

extension Stack {
	struct CurrentStackTitle: ParsableCommand {
		static let configuration = CommandConfiguration(
			commandName: "\n  ---------------------- \n  | Current Stack        \n  ----------------------"
		)
	}
}

extension Stack {
	struct InterStackTitle: ParsableCommand {
		static let configuration = CommandConfiguration(
			commandName: "\n  ---------------------- \n  | Cross-Stack Actions  \n  ----------------------"
		)
	}
}

extension Stack {
	struct ManageStackTitle: ParsableCommand {
		static let configuration = CommandConfiguration(
			commandName: "\n  ---------------------- \n  | Manage Stacks        \n  ----------------------"
		)
	}
}

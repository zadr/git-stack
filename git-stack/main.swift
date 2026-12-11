//
//  main.swift
//  git-stack
//
//  Created by Zachary Drayer on 11/21/21.
//

import ArgumentParser
import Foundation

struct Stack: ParsableCommand {
	static let configuration = CommandConfiguration(
		commandName: "git-stack",
		abstract: "Manage a stack of commits across branches",
		subcommands: [
			// information about stacks
			InformationTitle.self,
			List.self,

			// mutate current stack
			CurrentStackTitle.self,
			Track.self,
			// add Squash.self to combine N commits down into one
			Split.self,
			Remove.self,

			// inter-stack operations
			InterStackTitle.self,
			Move.self,
			Replay.self,
			Reset.self,

			// manage available stacks
			ManageStackTitle.self,
			New.self,
			Save.self,
			Update.self,
			Delete.self
		],
		defaultSubcommand: List.self
	)
}

Stack.main()

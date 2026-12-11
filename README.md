# git-stack

Manage a stack of commits across branches.

A stack is a branch and its commits. A stack can start from a different stack.

- Upstream: the branches that the current branch starts from.
- Downstream: the branches that start from the current branch.

## Status

Prototype. The subcommands parse their arguments. The git operations are not complete. Most subcommands print their arguments and stop.

## Requirements

- macOS 12 or later
- Xcode 13 or later
- `git` in `PATH`
- [swift-argument-parser](https://github.com/apple/swift-argument-parser) 1.x. Xcode resolves this package.

## Build

Open `git-stack.xcodeproj` in Xcode and build the `git-stack` scheme, or use the command line:

```sh
xcodebuild -project git-stack.xcodeproj -scheme git-stack -configuration Release -derivedDataPath build
```

The binary is `build/Build/Products/Release/git-stack`.

## Install

Copy the binary to a directory in `PATH`.

Git runs a program named `git-stack` in `PATH` as `git stack`. The two forms are equivalent:

```sh
git-stack list
git stack list
```

## Usage

```sh
git-stack <subcommand> [arguments]
git-stack --help
git-stack help <subcommand>
```

With no subcommand, `git-stack` runs `list`.

Positional arguments fill in the order shown in each usage line.

### Shared arguments

| Argument | Function |
| --- | --- |
| `<origin>` | The remote. Default: `origin`, unless the subcommand gives a different default. |
| `-s, --save` | Push the result to the remote after the operation. |

## Commands

### Stack information

#### list

List all known stacks.

```sh
git-stack list [--children] [--ancestors]
```

| Argument | Function |
| --- | --- |
| `-c, --children` | Find the downstream branches of the current stack. |
| `-a, --ancestors` | List the upstream branches of the current stack. |

### Current stack

#### track

Commit new work on the current stack.

```sh
git-stack track [<destination>] --message <message> [--all] [--send]
```

| Argument | Function |
| --- | --- |
| `<destination>` | The remote. Default: `origin`. |
| `-m, --message <message>` | Commit message. Required. |
| `-a, --all` | Commit all changed tracked files (`git commit -a`). |
| `-s, --send` | Force push to `<destination>` after the commit. `track` uses `--send`, not `--save`. |

#### split

Remove commits from the current branch. Put them in a new branch between the current branch and its downstream stacks.

```sh
git-stack split [<count>] <onto> [<origin>] [--save]
```

| Argument | Function |
| --- | --- |
| `<count>` | Number of commits to split off. Default: 1. |
| `<onto>` | Name of the new branch. Required. |

To set `<onto>`, give `<count>` first.

#### remove

Remove commits from the current branch.

```sh
git-stack remove <count> [<origin>] [--save]
```

| Argument | Function |
| --- | --- |
| `<count>` | Number of commits to remove. Required. |

### Cross-stack actions

#### move

Move commits from one stack to a different stack.

```sh
git-stack move <count> [<source>] [<destination>] [<origin>] [--save]
```

| Argument | Function |
| --- | --- |
| `<count>` | Number of commits to move. Required. |
| `<source>` | Branch that the commits come from. Default: empty. |
| `<destination>` | Branch that receives the commits. Default: empty. |
| `<origin>` | The remote. Default: empty. |

#### replay

Remove commits from the current branch. Add them to upstream or downstream branches.

```sh
git-stack replay [<origin>] --onto <onto> [--save]
```

| Argument | Function |
| --- | --- |
| `-o, --onto <onto>` | Where the commits go. Values: `parent`, `children`, `drop`. Required. |

#### reset

Discard all local changes. Replace them with HEAD from the remote.

```sh
git-stack reset [<origin>]
```

### Manage stacks

#### new

Start a new stack.

```sh
git-stack new [<name>] [<origin>] [--save]
```

| Argument | Function |
| --- | --- |
| `<name>` | Name of the new branch. Default: empty. |

#### save

Push all changes to the remote.

```sh
git-stack save [<origin>]
```

#### update

Pull changes from the remote into the local branches.

```sh
git-stack update [<origin>] [--branch <branch>] [--save]
```

| Argument | Function |
| --- | --- |
| `-b, --branch <branch>` | Branch name. Default: `main`. |

#### delete

Delete a stack and its downstream stacks.

```sh
git-stack delete [<origin>] [--save]
```

## Source layout

| Path | Content |
| --- | --- |
| `git-stack/main.swift` | Root command and subcommand list. |
| `git-stack/subcommands/` | One file for each subcommand. `track` is in `Commit.swift`. `Titles.swift` holds the group headings that `--help` shows. |
| `git-stack/internal/` | Git helpers: process call, current branch, upstream and downstream branch lookup, stash wrapper. |

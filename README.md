# agent-setup

The rules and tools I use with AI coding agents. They are kept in git so that I
can see why a rule changed, undo a bad edit, and set up another computer.

## What is here

- [`AGENTS.md`](AGENTS.md): rules my agents follow in every project, with the
  reason for each group.
- [`statusline-command.sh`](statusline-command.sh): a Claude Code status line that
  shows the model, how full the context is, and the session cost. It needs `jq`.
- [`scripts/install.sh`](scripts/install.sh): links these files into place.
- [`scripts/check-private.sh`](scripts/check-private.sh): blocks a commit that
  contains private details or secrets.

## Use it

The rules are personal, so copy the parts you like instead of installing all of
them. To install everything, look at what would change first:

```bash
git clone https://github.com/shermanhui/agent-setup.git
cd agent-setup
scripts/install.sh --dry-run ~/path/to/projects
scripts/install.sh ~/path/to/projects
```

Existing files are renamed to a backup. The status line also needs this in
`~/.claude/settings.json`:

```json
{
  "statusLine": {
    "type": "command",
    "command": "~/.claude/statusline-command.sh"
  }
}
```

## Keeping private details out

This repo is public, so nothing about my own machine belongs in it. Those rules go
in an `AGENTS.local.md` in the projects folder, outside this repo.

Git ignores every file that `.gitignore` does not list. The commit check also looks
for home folder paths, IP addresses, email addresses, secrets and a private list of
words. To turn it on in a new clone:

```bash
brew install gitleaks
git config core.hooksPath .githooks
mkdir -p ~/.config/agent-setup
touch ~/.config/agent-setup/private-words.txt   # then add one word per line
```

The check does not read commit messages or PR descriptions, and it cannot recognise
a private detail written in ordinary words. Read the full diff before pushing.

## Credits

- The writing rules are a short version of [tropes.fyi](https://tropes.fyi) by
  [ossama.is](https://ossama.is), shared under
  [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
- The workflow skills I use come from
  [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills).
- The layout follows
  [steipete/agent-scripts](https://github.com/steipete/agent-scripts).

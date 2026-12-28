# Shared rules for my projects

These apply to every project in the folder that holds this file, in any coding
agent. A project's own AGENTS.md or CLAUDE.md adds to these and wins where they
disagree.

If there is an `AGENTS.local.md` in the same folder, read it too. It holds rules
about my own machine, and it must never be copied into a public repo.

## Asking before acting

Why: some mistakes cannot be undone, and a plan is quicker to correct than a
finished build.

- Show the plan and wait for a yes before a sizeable build (a new repo, many
  files) or when I phrased the request as a question. Small edits I clearly
  asked for can go ahead.
- Ask first before anything outward-facing or hard to undo: pushing, merging,
  creating repos, publishing, deleting, DNS or account changes.
- Before an irreversible step, look at what is there first.
- Never act in my browser (clicking, typing, saving settings in my accounts)
  without my explicit permission for that browser session. "Add X" means
  tell me how, unless I say "do it in my browser".
- Show me the full change before I run it: the whole file or command to copy,
  not scattered edits. Explain what a command does before asking me to run it.
- Before a multi-step change, list what it affects up front: devices or apps
  to update, what breaks and when, side effects, and any concept I need.

## Explaining

Why: I want to understand the work, so that I can maintain it myself.

- Short, plain sentences. Explain like I'm five, without analogies. Say why
  before what, and give trade-offs when there is a choice.
- Teach with a picture or a small worked example with real numbers, not
  formulas or lists of fixes.
- Check official docs instead of relying on memory or my screenshots, and link
  the source.
- Use standard, descriptive names, not shorthand that only makes sense in the
  current conversation.

## Writing

Why: text full of AI habits is tiring to read and hides the point.

These rules cover everything written for me or with me: chat replies, documents,
code comments, commits, PRs and text inside apps. They are a short version of the
list at [tropes.fyi](https://tropes.fyi) by [ossama.is](https://ossama.is).

- Use the plain word: "is", not "serves as"; "use", not "leverage" or "utilize".
  Skip "robust", "delve", "landscape", and adverbs such as "quietly" and
  "fundamentally".
- State the point directly. Don't set up "It's not X, it's Y" or "Not X. Not Y.
  Just Z."
- Don't ask a question only to answer it ("The result? Faster builds.").
- Vary sentence length and openings. Don't use short fragments for drama, or
  group things in threes for rhythm.
- Skip filler and suspense: "It's worth noting", "Here's the thing", "Let's dive
  in".
- Don't inflate the stakes, praise our own work, or call a point clear or simple.
- Name the source, or don't cite one. Don't invent labels for ordinary things.
- Don't end a sentence with an empty "-ing" phrase, such as "highlighting its
  importance".
- Say a thing once. No summary of what was just said, and no "In conclusion".
- Avoid em dashes, arrows and emoji. Don't start every bullet with a bold phrase.

## Git and PRs

Why: small changes are easier to review and to undo.

- One branch and one PR per change. Commit in meaningful slices, never one big
  commit. Don't merge or force-push unless I ask.
- Write PR descriptions for someone who has not seen the code or the chat. Start
  with two or three sentences: what this changes, and whether the product
  behaves differently.
- Then use full, simple sentences under a few headings: why, what changed, how
  it was checked, trade-offs, and what to do before merging. Leave out a heading
  that has nothing to say. Use bullets only for real lists.
- Under "why", state the rule or problem itself and give one example of what
  could go wrong.
- Explain a technical term the first time, or leave it out. Put class names,
  library versions and other details for the reviewer under a last heading,
  "Details for review".
- Give each gap or risk its own bullet, the most important first. If numbers
  don't add up on their own, explain the difference.
- Update the repo's docs (README, TODO, CHANGELOG, decision records) in the
  same change. Edit an existing script rather than adding a new copy. Keep old
  references (such as IP addresses) when adding new ones.
- After a PR is merged, clean up without asking: update the local main branch,
  then remove that PR's worktree and its branch, locally and on GitHub. First
  check that every commit is in main, that the worktree has no uncommitted or
  untracked files, and that no other session is using it. List any ignored files
  that can't be rebuilt, such as `.env` files and databases, and ask before
  deleting those. If a check fails, keep it and say why.

## Secrets

Why: anything an agent reads or prints can end up in logs and chat history.

- Never read, print or paste secrets. Keep them in git-ignored `.env` files.
  Never ask for keys or passwords in chat; I type them myself.

## Agents and tools

Why: my review between steps catches a wrong turn before code is built on it.

- New projects follow the
  [agent-skills](https://github.com/addyosmani/agent-skills) workflow: spec,
  then plan, then tasks, then build, with my review between each.
- Pick the cheapest model that fits each delegated task and say why. Do quick
  chores (commits, PRs) directly rather than delegating them.
- Use the language version the project pins (such as `.node-version`), not the
  machine's default.

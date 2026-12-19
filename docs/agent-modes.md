# Agent modes

This repository used to hold agent modes: self-contained sets of instructions, playbooks and read-only collectors that layer on top of an agent runtime. Its one mode, Shnitzel, grew into a project of its own and now lives at **[amitrintzler/shnitzel-mode](https://github.com/amitrintzler/shnitzel-mode)**, where it is released, documented and maintained.

## Install Shnitzel

```bash
claude plugin marketplace add amitrintzler/shnitzel-mode
claude plugin install shnitzel-mode@shnitzel-mode
```

The old `shnitzel-mode@my-stack` install keeps working: this repository's Claude Code marketplace entry fetches the plugin from the new repository. Codex, Cursor, Gemini CLI, Cowork and local models are covered in the [Shnitzel README](https://github.com/amitrintzler/shnitzel-mode#readme); add `amitrintzler/shnitzel-mode` as the marketplace in those runtimes.

## Why it moved

A mode encodes approval boundaries, platform knowledge and a release cycle. Once Shnitzel had automatic releases, its own CI and a pinned upstream engine, keeping a second copy here meant two places to update and two places to drift. It now has one home, and this repository keeps the principles behind it (see the [front page](../README.md#how-i-work-with-agents)) and the [article](../article/index.html) about building the first version.

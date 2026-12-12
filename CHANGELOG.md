# Changelog

Per-mode changelogs live in each mode's folder. This file records changes to the repository itself.

## 2026-12-05

Rewrote the root README as the front page of the repository: Shnitzel mode first, with what it does, a two-line install and clear credit to Lauren Tan's pstack and the pstack-claude port, then the working principles behind it, the other projects, and the tech radar. Version numbers moved out of the root README into the mode changelog, so a release no longer needs to edit it.

Added an Agent workflow section to the radar with pstack (poteto-mode) and Shnitzel mode, and a Game of Options page under `projects/` describing how a one-person product is run with coding agents.

Corrected the attribution line in the article and the social post: they said no pstack content was copied, which stopped being true when Shnitzel began building a derived engine. They now match NOTICE.

Fixed the mode guide: install from `amitrintzler/my-stack` rather than a placeholder path, and no stale version number.

## 2026-08-26

Restructured as a multi-mode repository. The kit that was a standalone tree is now `modes/shnitzel-mode/`, installable on its own or through the root marketplace file, which leaves room for a second mode without reshaping anything.

Added a root README aimed at someone arriving with no context, a contributing guide covering how to add a mode, `scripts/check-all.sh` to validate every mode with one command, and CI that runs it alongside two behavioural checks.

The article moved to `article/` with all nine figures rendered as images, plus square cards for sharing.

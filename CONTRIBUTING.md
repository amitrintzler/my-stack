# Contributing

## Shnitzel mode

Shnitzel lives in its own repository now. Issues and pull requests for it go to [amitrintzler/shnitzel-mode](https://github.com/amitrintzler/shnitzel-mode), which has its own [contributing guide](https://github.com/amitrintzler/shnitzel-mode/blob/HEAD/CONTRIBUTING.md).

## Adding a tool to the radar

Copy [TEMPLATE.md](TEMPLATE.md) into the right file under `domains/`, fill in why you use it, your pattern and the gotchas, then add it to `radar/` if its status is Adopt, Trial or Hold. An entry earns its place with a reason, not a feature list.

## House rules

The long dash character is banned in new text. Every claim about a tool should be something you ran, not something you read.

## Checks

Run `scripts/check-all.sh` before opening a pull request. It checks that JSON parses, that every script passes `bash -n`, that relative links in markdown resolve, and that no absolute home directory path slipped in. CI runs the same script and validates the plugin marketplace.

# Jamesy0ung Tap

## How do I install these formulae?

`brew install jamesy0ung/tap/<formula>`

Or `brew tap jamesy0ung/tap` and then `brew install <formula>`.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "jamesy0ung/tap"
brew "<formula>"
```

## jesse-skills

Install [Jesse Merhi’s skills](https://github.com/jesse-merhi/skills) for Claude with Opus.

```sh
brew install jamesy0ung/tap/jesse-skills
jesse-skills --harness claude --model opus
```

If you already installed from a clone, replace the second command with this one while the clone still exists.

```sh
jesse-skills --harness claude --model opus --previous-source ~/repos/skills/skills
```

Re-run the installer after each upgrade to refresh skills and commands.

```sh
brew upgrade jesse-skills && jesse-skills --harness claude --model opus
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).

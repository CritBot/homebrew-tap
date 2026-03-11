# critbot/homebrew-tap

Homebrew tap for [critbot](https://github.com/critbot) tools.

## Install

```bash
brew install critbot/tap/claude-review
```

## Tools

| Formula | Description |
|---------|-------------|
| `claude-review` | Multi-agent AI code review CLI powered by Claude |

## Update SHA256 checksums after a release

After `claude-review` publishes a new GitHub release, update the SHA256 hashes in
`Formula/claude-review.rb` to match the new binaries:

```bash
curl -sL <release-url>.tar.gz | shasum -a 256
```

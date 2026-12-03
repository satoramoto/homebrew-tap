# satoramoto/tap

Homebrew formulae for [satoramoto](https://github.com/satoramoto)'s tools.

```bash
brew install satoramoto/tap/agentmon
brew install satoramoto/tap/gemstone
```

| Formula | What it is |
|---|---|
| `agentmon` | Terminal monitor for what AI coding agents (Claude, Codex) cost your Mac: per-session CPU, memory, disk and network. macOS only. |
| `gemstone` | Pearl (PRL) miner for Apple silicon GPUs over Metal, to any standard Pearl stratum pool. **Has a 1% developer fee** (see below). Apple silicon only. |

## How the formula is built

`agentmon` is a Ruby gem. The formula installs it and its runtime gems (`r2ui`, `fiddle`) from
RubyGems into the keg's `libexec`, runs them with Homebrew's `ruby`, and puts a wrapper in `bin`
that sets `GEM_HOME`/`GEM_PATH` to `libexec`, so it doesn't see or touch your own Ruby or gems.

## Updates

agentmon's `Homebrew` workflow (`.github/workflows/homebrew.yml` in
[satoramoto/agentmon](https://github.com/satoramoto/agentmon)) runs after each release reaches
RubyGems: it points the formula at the new gems, installs, tests and audits it on macOS, and pushes
here. The formula changes only with an agentmon release. Run that workflow by hand to retry.

To change the formula by hand, check it locally before pushing:

```bash
brew install --build-from-source satoramoto/tap/agentmon
brew test agentmon
brew audit --strict agentmon
```

## Gemstone

`gemstone` mines Pearl on an Apple silicon Mac's GPU through Metal (about 17 TH/s on an M6),
to any standard Pearl stratum pool. Every GPU passes a self-test before the pool is contacted,
and every share is checked on the CPU before it is sent.

```bash
gemstone pools                                   # the pools it knows by name
gemstone selftest --algo prl                     # check this Mac's GPU
gemstone mine --algo prl -o kryptex -u YOUR_PRL_ADDRESS.WORKER
```

**Developer fee: 1%.** One minute in every 100 minutes of mining is mined for the developer's
address, on the same pool you chose, under the worker name `devfee`. Gemstone prints this when
it starts (`developer fee: 1% (60 s of every 100 min ...)`) and when each fee minute begins and
ends. The binary is signed with a Developer ID and notarized by Apple; the release page lists
its SHA-256.

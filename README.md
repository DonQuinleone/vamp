<p align="center"><img src="assets/logo/lockup.svg" alt="Vamp" width="320"></p>

A keyboard-first terminal for macOS and Linux, written in [Blood](https://github.com/anomalyco/blood).

## What it does

- Projects, listed in a sidebar, each with its own terminals.
- Splits, to run several shells side by side.
- Command tracking: jump between the commands you ran and copy their output.
- A hosts dialog for opening shells on your servers.
- Terminals for AI tools such as Claude Code, Codex and OpenCode, with a status word showing what each is doing.
- Themes.
- Session restore, so projects and layouts come back when you reopen it.

## Build

Install Blood by following the instructions at https://github.com/anomalyco/blood. Vamp pins toolchain 0.0.26, which Blood downloads on first use.

```sh
blood test
blood build --release -o build/vamp
./build/vamp
```

On macOS, `tools/bundle-macos.sh` builds `build/Vamp.app`. On Linux, `tools/install-linux.sh` installs the binary, the desktop entry and the icons under `~/.local`, or under `PREFIX` if you set it.

## Licence

MIT. See [LICENSE](LICENSE).

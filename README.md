# tmux-kanti

Press `prefix + A` on a running build and walk away. tmux tells you, out loud, when it is done.

![tmux with a running build, and the voice that says when it is done](preview.png)

A small English voice for tmux. 254 KB, on your computer. No account and no network request when it speaks.

**[Hear it first](https://kantiai.com/?utm_source=tmux&utm_medium=listing)**: type a sentence and listen in your browser.

## Install

With [TPM](https://github.com/tmux-plugins/tpm), add this to `~/.tmux.conf` and press `prefix + I`:

```tmux
set -g @plugin 'kantiai/tmux-kanti'
```

Without TPM:

```sh
git clone --depth 1 https://github.com/kantiai/tmux-kanti ~/.tmux/plugins/tmux-kanti
echo "run-shell ~/.tmux/plugins/tmux-kanti/kanti.tmux" >> ~/.tmux.conf && tmux source ~/.tmux.conf
```

The voice program for macOS and Linux is in the repository. There is nothing else to install.

## Two keys

| Key | What it does |
|---|---|
| `prefix + A` | Says when the command in this pane is done: "cargo finished in 3 minutes 5 seconds, in window api." Press it again to forget |
| `prefix + K` | Reads the text you copied last. Press it again to stop |

Other keys, if you like:

```tmux
set -g @kanti-announce-key 'a'
set -g @kanti-read-key 'k'
```

From any script: `~/.tmux/plugins/tmux-kanti/kanti-notify "Your coffee is ready."`

For every long command in every shell, not only the ones you mark, see [kanti-notify](https://github.com/kantiai/kanti-notify) for zsh and bash.

tmux 3.1 or newer. English only. On Linux it plays through `paplay`, `pw-play`, `aplay` or `ffplay`.

## Tested

[Every change runs](.github/workflows/test.yml) in the real tmux on Linux and macOS, installed by the real TPM.

## Licence

Apache-2.0. The voice comes from the [Kanti SDK](https://github.com/kantiai/kanti-sdk), with `NOTICE` and `CMUDICT-LICENSE`.

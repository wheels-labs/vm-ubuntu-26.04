# vm-ubuntu-26.04

The official image of [wheels](https://github.com/wheels-labs/wheels) that others are built on:
Ubuntu's official cloud image, with `qemu-guest-agent`, common tools and
[Oh My Bash](https://github.com/ohmybash/oh-my-bash). All are pinned: the packages by a moment of
[Ubuntu's snapshots](https://snapshot.ubuntu.com), Oh My Bash by its commit and checksum.

| For | Tools |
|---|---|
| files and text | `jq`, `unzip`, `zip`, `tree`, `file`, `nano`, bash completion |
| the network | `dig`, `ping`, `traceroute`, `mtr`, `nc`, `socat`, `tcpdump`, `iperf3` |
| the system | `htop`, `lsof`, `strace`, `iostat` |

A VM's user gets Oh My Bash with its default theme and aliases (`cp` and `mv` ask before they
overwrite, only in a shell that you type in); `~/.bashrc` has its settings. It doesn't look for updates:
a new version comes with a new image. root has a plain bash.

Starting from `v0.1.1`, it is prebuilt and downloaded automatically from `ghcr.io/wheels-labs/vm-ubuntu-26.04`
when a spot or another image needs it, without logging in. To build it yourself instead:

```bash
wheels vm build wheels-labs/ubuntu-26.04:v0.2.0
```

To build an image of your own on it, write `from: {vm: wheels-labs/ubuntu-26.04:v0.2.0}` in its `vm.yaml`.

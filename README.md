# vm-ubuntu-26.04

The official image of [wheels](https://github.com/wheels-labs/wheels) that others are built on:
Ubuntu's official cloud image, with `qemu-guest-agent`. Both are pinned, the packages by a moment
of [Ubuntu's snapshots](https://snapshot.ubuntu.com).

Starting from `v0.1.1`, it is prebuilt and downloaded automatically from `ghcr.io/wheels-labs/vm-ubuntu-26.04`
when a spot or another image needs it, without logging in. To build it yourself instead:

```bash
wheels vm build wheels-labs/ubuntu-26.04:v0.1.2
```

To build an image of your own on it, write `from: {vm: wheels-labs/ubuntu-26.04:v0.1.2}` in its `vm.yaml`.

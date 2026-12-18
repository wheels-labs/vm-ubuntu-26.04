# vm-ubuntu-26.04

The official image of [wheels](https://github.com/wheels-labs/wheels) that others are built on:
Ubuntu's official cloud image, with `qemu-guest-agent`. Both are pinned, the packages by a moment
of [Ubuntu's snapshots](https://snapshot.ubuntu.com).

```bash
wheels vm build ubuntu-26.04@v0.1.0
```

To build an image of your own on it, write `from: {vm: ubuntu-26.04@v0.1.0}` in its `vm.yaml`.

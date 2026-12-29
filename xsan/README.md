# Xsan volumes on macOS

Use `xsanc` on a Mac that is already part of an Xsan SAN. It uses Apple's
`xsanctl`, included in macOS Big Sur and later. It requires no Server app
or installation step.

From the root of this repository, run `bash xsan/xsanc help` for usage.
To check the volumes, mount one by name, and verify its state on this Mac:

```sh
sudo /bin/bash xsan/xsanc list
sudo /bin/bash xsan/xsanc mount FinalVideoFiles
sudo /bin/bash xsan/xsanc status
```

Replace `FinalVideoFiles` with a volume name from the list. Quote names
containing spaces. Both `list` and `status` run `xsanctl list`.

When all users and applications on this Mac have finished using the volume,
unmount it and check the list again:

```sh
sudo /bin/bash xsan/xsanc unmount FinalVideoFiles
sudo /bin/bash xsan/xsanc list
```

For SAN setup and controller administration, see `man xsanctl` and Apple's
[Xsan Management Guide](https://developer.apple.com/support/downloads/Xsan-Management-Guide.pdf).
Page 21 covers mounting and unmounting volumes.

Run `bash xsan/tests/xsanc_test.sh` to test the helper without sudo or a SAN.

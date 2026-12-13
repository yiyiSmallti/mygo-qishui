# MyGo 0.1.26 enhancement migration

The official GitHub release API identifies v0.1.26 as a stable release. The tag
points to commit `3fe4c8bb5678fafcb559d2e7cb8689e7126d63f1`.

The Windows x64 archive SHA256
`917e2830793c3f8c800672724c91a4aaade5f7d4a9714a7a38e69dfa082e04a4`
matches both the official release API and the verified release SHA256SUMS file.
The extracted MyGo Music.exe SHA256 is
`f665d9db6403eea471000ab3f97f237ff5cc2e2f03e93bdec74c424a5c9dbf49`.

The local 0.6.17 verification build preserves the pending proxy and library changes from the
working copy. Plugin actions run from the Installed tab of the official
Plugins page without navigating away, and taskbar controls remain in Settings.
The Windows package contains the rebuilt MyGo 0.1.26 player and its corresponding
source. The Mac package contains a cross-compiled Apple Silicon login helper.

Plugin tests passed (150), taskbar tests passed over five runs, the Installed
tab action regression passed over five runs, and installer tests passed.
Native enhancement
installation and restart remain user-controlled. Mac runtime was not tested.

## Final checks

- All eight packages in the enhanced player's internal test suite passed with
  the normal timeout. An exploratory two-minute run ran out of time during
  the upstream Stage Sparks test while rendering frames.
- The packaged read-only installer reported `not-installed` for a suspended
  fixture using the verified official 0.1.26 executable. The fixture did not
  execute player code.
- The live installer check reported `unknown`. The running process was still
  mapped to the renamed 0.1.25 image, while the normal installed path already
  contained the verified official 0.1.26 file. The local plugin and executable
  were left untouched, and the user can reopen MyGo to use the new on-disk version.

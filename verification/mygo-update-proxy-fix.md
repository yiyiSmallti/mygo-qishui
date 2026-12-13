# 0.6.16 Windows plugin update proxy fix

The plugin installer used Go's default HTTP transport rather than the user's
Windows manual proxy. This caused GitHub release checks to time out even when
the same request succeeded through the configured proxy.

The enhanced player's plugin installer now reads the enabled manual proxy and
bypass list dynamically. Explicit proxy environment variables take precedence;
PAC and other platforms retain the framework resolver. NO_PROXY entries are
combined with the Windows bypass list. Addresses are not hardcoded.

Validation: real GitHub HTTPS request through the configured Windows proxy
returned HTTP 200. A local fake proxy regression test forwards an otherwise
unresolvable destination and verifies local/bypass destinations remain direct.
149 plugin tests and installer tests passed. Installation and the actual
settings-page refresh still require verification after the native restart.

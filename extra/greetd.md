# Noctalia Greeter

Install `greetd` and `noctalia-greeter`. In the root-owned
`/etc/greetd/config.toml`, keep the distribution's terminal settings
and set the default session to:

```toml
[default_session]
command = "/usr/bin/noctalia-greeter-session"
user = "greeter"
```

This selects Noctalia Greeter as the login screen. After checking the
config, enable `greetd.service` for the next boot. Manage this file
separately from home Stow, which links into a user-writable checkout.

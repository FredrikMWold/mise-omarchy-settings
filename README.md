# mise-omarchy-settings

An experimental [mise bootstrap settings plugin](https://mise.jdx.dev/bootstrap/settings-plugins.html)
that applies [Omarchy](https://omarchy.org) default apps and the monospace font.
It needs `experimental = true` in mise's settings.

```toml
[bootstrap.plugins]
omarchy = "https://github.com/FredrikMWold/mise-omarchy-settings"

[bootstrap.settings.omarchy.defaults]
agent = "copilot"       # omarchy default agent --select <value>
browser = "chrome"      # omarchy default browser --install <value>
terminal = "kitty"      # omarchy default terminal --install <value>
editor = "code"         # omarchy default editor --install <value>
dictation = "voxtype"   # omarchy-install-dictation-<value>

[bootstrap.settings.omarchy.font]
monospace = "FiraCode Nerd Font"  # omarchy font set <value>
```

Values are read back with the same commands' getters, so mise only runs a setter
when a value differs. A setter may install a missing app through Omarchy, which
can prompt and use sudo in the terminal.

The coding agent must already be installed (for example via `[tools]`).
Selecting it as the default does not open an agent session or installer.

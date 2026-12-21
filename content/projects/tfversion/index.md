+++
date = 2024-03-04T08:00:00+01:00
title = "tfversion"
tags = ["Open Source", "Terraform"]
+++

[tfversion](https://tfversion.xyz) is an open source Terraform version management tool.
While working as a consultant in Cloud and Infrastructure, switching between Terraform versions was a daily need.
Existing tools to switch versions were not intuitive or maintained well, so together with [Bruno Schaatsbergen](https://bschaatsbergen.com), we built our own.

The latest release is [v0.2.1](https://github.com/tfversion/tfversion/releases/tag/v0.2.1) from August 2024.

The easiest way to get started with `tfversion` is using Homebrew:

```bash
brew install tfversion/tap/tfversion
```

Then you can run the following commands to install and use the latest stable version:

```bash
tfversion install --latest

# better: put this in your `ZSH` or `Bash` profile
export PATH="$HOME/.tfversion/bin:$PATH"

tfversion use --latest
```

A full usage guide can be found on the [official website](https://tfversion.xyz).

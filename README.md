# Curriculum Vitae

This repository contains the source code used to compile my Curriculum Vitae (CV).

## Design

Structure and formatting prioritize Application Tracking System (ATS) compatibility and information density over aesthetic appeal.

## Prerequisites

All dependencies are included in the project's development environment, which can be activated via Nix (recommended):

```shell
nix develop
```

For more details, see the [NixOS Wiki](https://wiki.nixos.org/wiki/Development_environment_with_nix-shell).

> [!WARNING]
> Currently, the project's development environment only supports x86-64 on Linux.

Alternatively, install dependencies manually:

- Typst ≥ 0.15.1
- [Arial](https://fonts.adobe.com/fonts/arial) font

## Compilation

The document can be compiled in PDF format via:

```shell
typst compile main.typ CV.pdf
```

If this fails, see the [prerequisites](#prerequisites).

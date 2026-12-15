# Floema

A terminal emulator for Linux, built on [Genoma](https://github.com/AkusenArcade/Genoma) and part of the
[Bioma](https://github.com/AkusenArcade/Bioma) ecosystem.

Phloem is the living tissue that carries what a plant makes to where it is
needed. Bioma, Genoma, Rizoma, Floema.

Not another Alacritty clone: each command a capsule, what runs alive, tabs, a
cursor that travels, the folder's commands a key away — with the keyboard
layouts and dead keys Alacritty handles, and its speed.

Status: usable, on the AUR as `floema`. See [`docs/plan.md`](docs/plan.md) and the
brainstorm it comes from, [`docs/questions.md`](docs/questions.md).

On Arch, from the AUR:

```
paru -S floema        # or yay
```

Or for this user, from a clone:

```
./install.sh          # ~/.local: floema, its desktop entry and icon
./install.sh --here   # the same, running from this checkout
floema [folder] [-e command …]
```

It needs Genoma 0.1.35 or later (g.terminal, and GENOMA_NO_RELOAD so
that an upgrade does not close its tabs). To make it the desktop's
terminal, switch it on in its settings (the corner button); that needs
`xdg-terminal-exec`.

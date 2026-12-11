# macos flake

## how to install

first build

```sh
nix run home-manager/master -- switch --flake .#matvii # change matvii to ur username
```

btw u should change some things in home/default.nix to proper work

next rebuilds

```sh
home-manager switch --flake .#matvii
```

updating packages

```sh
nix flake update
```

and then rebuild

## common issue

if u can't update flake because of sha256, u should try run with path

```sh
nix flake update --flake path:$HOME/.dotfiles
home-manager switch --flake path:$HOME/.dotfiles/#matvii
```

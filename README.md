# macos flake

## how to install

first build

```sh
sudo nix run nix-darwin/master#darwin-rebuild -- switch --flake .#someones-mac # change someones-mac to ur hostname
```

btw u should change some things in darwin/default.nix, flake.nix and home/default.nix to proper work (username, hostname)

if it says smth about /etc/nix/nix.conf or other files in /etc, rename them to *.before-nix-darwin and run again

next rebuilds

```sh
sudo darwin-rebuild switch --flake .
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
sudo darwin-rebuild switch --flake path:$HOME/.dotfiles/#someones-mac
```

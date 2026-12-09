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

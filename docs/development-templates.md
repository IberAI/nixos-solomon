# Development Templates

The root `nix develop` shell maintains this NixOS repository. Project templates
are separate flakes exported by `flake.nix`. Both templates pin the NixOS 26.11
Nixpkgs branch when a new project creates its own lock file.

## Create a project

Run `nix flake init -t` inside a new, empty project directory. Replace the
repository path below with the path to your clone:

```sh
mkdir my-c-project
cd my-c-project
nix flake init -t /path/to/nixos-solomon#c
nix develop
```

The `c` template provides the same `default` and `c` shells on x86_64 and
ARM64 Linux. It includes GCC, Clang, GDB, GNU Make, CMake, Ninja, pkg-config,
LLD, Mold, and Valgrind. It does not add CUDA. Use `nix develop .#c` when you
want to name the shell explicitly.

For a broader project:

```sh
mkdir my-project
cd my-project
nix flake init -t /path/to/nixos-solomon#dev-project
nix develop .#js
```

`dev-project` offers `default`, `js`, `c`, `python`, and `full` on both
architectures. `cuda` exists on x86_64 Linux only; its toolkit is also part
of `full` there. The default template is `dev-project`, so omitting
`#dev-project` gives the same files. Run `nix flake show` in the new project
to see the exported shells.

## Adjust and verify

Edit the new project's `flake.nix` to remove unused package groups and add
project dependencies. A template is copied once; later edits in this NixOS
repository do not update existing projects. Keep the project's generated
`flake.lock` in its Git repository for repeatable environments.

```sh
nix develop .#c
nix fmt
nix flake check
```

For automatic shell entry, copy `.envrc.example` to `.envrc` and run
`direnv allow` in that project. The file uses `use flake`; the workstation has
`nix-direnv` enabled. Use `nix flake update` inside the project when you decide
to refresh its pinned packages, then rerun its checks. For CUDA setup and host
driver requirements, see the [general template README](../templates/dev-project/README.md).

`nix flake init` copies the template into the current directory and does not
overwrite existing files. See the [Nix flake init reference](https://nix.dev/manual/nix/latest/command-ref/new-cli/nix3-flake-init.html).

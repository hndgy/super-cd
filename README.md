# super-cd

A smarter `cd` that offers to create directories when they don't exist.

```
$ cd my-new-project
Directory 'my-new-project' does not exist. Create it? [y/N] y
$ pwd
/home/user/my-new-project
```

## Install

```bash
git clone https://github.com/hndgy/super-cd.git
cd super-cd
bash install.sh
```

## Uninstall

```bash
cd super-cd
bash uninstall.sh
```

## How it works

`super-cd` replaces the built-in `cd` with a shell function that:

- Behaves exactly like normal `cd` for existing directories
- Prompts you to create the directory if it doesn't exist (using `mkdir -p` for nested paths)
- Warns you if the path exists but isn't a directory

Works with **bash** and **zsh**.

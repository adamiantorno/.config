# .config

This dir contains the dotfiles for my system.

### Requirements
- GNU Stow: 

### How to

## Stow packages

Depending on the dotfiles repo setup, there are diffent ways to stow packages:

1. If ALL packages have directories that match the path that they will have in 
the system (i.e. `~/.config/nvim`) AND this repository has been cloned into the 
system's home directory (`~/`), then use:
```
stow .
```

2. If only a single package has a dir that matches its system path AND this repo
is cloned into the system home directory, then use:
```
stow {PACKAGE_NAME(s)}
```

3. Else, use this command in the packages highest directory to stow it in a target
location in the system

```
stow -t {TARGET_DIR} .
```

### Notes

- To link a single file, use:
```
ln -sf {FILE_NAME} {TARGET_DIR}
```

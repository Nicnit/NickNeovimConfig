# NickNeovimConfig

My personal Neovim setup, built on [LazyVim](https://www.lazyvim.org).

## Dependencies

Neovim 0.11.2+, git, C compiler, Node, Go, Python 3, ripgrep, fd, a [Nerd Font](https://www.nerdfonts.com), and Pandoc

```sh
mv ~/.config/nvim ~/.config/nvim.bak
git clone https://github.com/Nicnit/NickNeovimConfig.git ~/.config/nvim
nvim
```

## Contents

- **Language support:** TypeScript, Python, C/C++, Go, Rust, YAML, Docker. Pyright picks up a project's `.venv` by itself.
- **Files:** Neo-tree on `<leader>e`. Harpoon: `<leader>a`
- See lua/plugins

## Updating

Run `:Lazy updaten`



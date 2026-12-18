# Neovim config

Config started by following along with TJ DeVries' [Advent of Neovim video series](https://www.youtube.com/playlist?list=PLep05UYkc6wTyBe7kPjQFWVXTlhKeQejM) (highly recommended to better understand how to configure Neovim!) and heavily adapted to make it my own.

## Tree-sitter

Rather than using a plugin, I've built parsers and placed them where they need to go Tree-sitter.

E.g., if you have a checkout of https://github.com/ionide/tree-sitter-fsharp:

```sh
cd fsharp
tree-sitter build
mv parser.so ~/.config/nvim/parser/fsharp.so
cp -r queries/ ~/.config/nvim/queries/fsharp/
```

.so files are large, so are gitignored.

## Roadmap

### Config to port from my old setup

- https://github.com/tpope/vim-sleuth

### Other potentially interesing plugins

- https://github.com/folke/trouble.nvim
- https://github.com/artemave/workspace-diagnostics.nvim

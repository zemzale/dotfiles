# Neovim setup

Use Neovim 0.12 or newer for the full configuration. On 0.11, native LSP completion uses server trigger characters and the bundled Tree-sitter parsers can still be used.

## Tree-sitter parsers

On Windows, macOS, and Linux, put `tree-sitter` (CLI 0.26.1 or newer), `curl`, `tar`, and a C compiler on the PATH inherited by Neovim. On Windows, use the native `tree-sitter.exe` and reopen your terminal after changing PATH. Run `:checkhealth nvim-treesitter` to check the setup.

Install the parsers used by this config with `:TSInstall go lua php javascript typescript markdown templ`. Run `:TSUpdate` after updating nvim-treesitter to keep installed parsers compatible.

## Local GitLab plugin

The config loads your checkout of `gitlab.nvim` from `~/git/personal/gitlab.nvim` if it exists. Set `GITLAB_NVIM_DIR` before starting Neovim to use a different checkout.

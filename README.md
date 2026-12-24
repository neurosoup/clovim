# clovim

Ask Claude how to do something in Neovim. One question, one answer in a split at the bottom.

Requires Neovim 0.10+ and a logged-in [Claude Code](https://code.claude.com) CLI.

## Setup

Install with Neovim's built-in plugin manager, `vim.pack` (Neovim 0.12+). The repository is private,
so Git must already be able to clone it without prompting (for example after `gh auth setup-git`).

```lua
vim.pack.add({ 'https://github.com/neurosoup/clovim' })

require('clovim').setup({
  model = 'sonnet',          -- alias or full model name
  config_dir = '~/.claude',  -- account to use, e.g. '~/.qlaude'
})

vim.keymap.set('n', '<leader>?', require('clovim').ask, { desc = 'Ask Claude about Neovim' })
```

Neovim asks to confirm the install on the next start. To update later, run
`:lua vim.pack.update({ 'clovim' })` and confirm with `:write`.

## Use

- `:Clovim how do I delete inside quotes?`
- `:Clovim` prompts for the question.
- `q` or `<Esc>` closes the window; closing it while waiting cancels the request.

## Options

| Option | Default | Meaning |
|---|---|---|
| `model` | `'sonnet'` | Passed to `claude --model` |
| `config_dir` | `nil` | Claude Code config directory of the account; `nil` keeps Neovim's environment |
| `effort` | `nil` | Passed to `claude --effort` |
| `system_prompt` | Neovim usage prompt | Your Neovim version, OS and leader key are appended |
| `timeout` | `120000` | Milliseconds |
| `include_config` | `true` | Send your config files with each question |
| `height` | `15` | Lines of the answer split |
| `cmd` | `'claude'` | CLI executable |

## Accounts

An account is a Claude Code config directory. To create a second one, log in once:

```sh
env CLAUDE_CONFIG_DIR=$HOME/.claude-work claude auth login
```

When `config_dir` is set, `ANTHROPIC_API_KEY`, `ANTHROPIC_AUTH_TOKEN` and `CLAUDE_CODE_OAUTH_TOKEN`
are removed from the CLI's environment so they cannot override that login.

The CLI runs with no tools and in safe mode: it cannot read or change files, and your `CLAUDE.md`,
hooks, plugins and MCP servers are not loaded. Sessions are not saved.

With `include_config`, every `.lua` and `.vim` file under `stdpath('config')` (except `pack/`, up to
200 kB) is sent to Anthropic with the question. Keep secrets out of those files or turn it off.

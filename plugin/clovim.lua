vim.api.nvim_create_user_command('Clovim', function(opts)
  require('clovim').ask(opts.args)
end, { nargs = '*', desc = 'Ask Claude how to do something in Neovim' })

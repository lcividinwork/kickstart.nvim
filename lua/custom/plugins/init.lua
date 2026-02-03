-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information
return {
  -- vim.api.nvim_create_autocmd('BufRead,BufNewFile', {
  --   desc = 'Add lsp recognition for tfvars files',
  --   pattern = { '*.tfvars', '*.auto.tfvars' },
  --   callback = function()
  --     vim.bo.filetype = 'terraform'
  --   end,
  -- }),
}

---@module 'lazy'
---@type LazySpec
return {
  -- vim.api.nvim_create_autocmd('BufRead,BufNewFile', {
  --   desc = 'Add lsp recognition for tfvars files',
  --   pattern = { '*.tfvars', '*.auto.tfvars' },
  --   callback = function()
  --     vim.bo.filetype = 'terraform'
  --   end,
  -- }),
}

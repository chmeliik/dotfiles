return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    local nvim_ts = require("nvim-treesitter")

    local dont_enable = { "gitcommit" }

    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("user.treesitter", {}),
      callback = function(event)
        local filetype = event.match

        local lang = vim.treesitter.language.get_lang(filetype)
        if
          lang == nil
          or vim.tbl_contains(dont_enable, lang)
          or not vim.tbl_contains(nvim_ts.get_available(), lang)
        then
          return
        end

        -- auto-install parser if not yet installed
        nvim_ts.install(lang):wait(10000)

        -- enable nvim built-in treesitter integration
        local ok, err = pcall(vim.treesitter.start, event.buf, lang)
        if not ok and err ~= nil then
          vim.notify(err, vim.log.levels.ERROR)
        end
      end,
    })
  end,
}

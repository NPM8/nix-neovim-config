vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("user.treesitter", { clear = true }),
  callback = function(event)
    local filetype = vim.bo[event.buf].filetype
    local lang = vim.treesitter.language.get_lang(filetype)
    if not lang or not vim.treesitter.language.add(lang) then
      return
    end

    vim.treesitter.start(event.buf, lang)
    if filetype == "org" then
      vim.bo[event.buf].syntax = "ON"
    end
    if lang ~= "python" and lang ~= "css" and vim.treesitter.query.get(lang, "indents") then
      vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})

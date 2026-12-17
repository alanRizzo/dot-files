-- ===================================================================
-- Auto-pairs - Cierre automático de paréntesis, llaves, etc.
-- ===================================================================

return {
  "windwp/nvim-autopairs",
  event = "InsertEnter",
  opts = {
    check_ts = true, -- Usar treesitter
    ts_config = {
      lua = { "string" }, -- No agregar pares en strings de lua
      javascript = { "template_string" }, -- No agregar pares en template strings
      java = false, -- Deshabilitar para java
    },
    disable_filetype = { "TelescopePrompt", "vim" },
    fast_wrap = {
      map = "<M-e>",
      chars = { "{", "[", "(", '"', "'" },
      pattern = [=[[%'%"%>%]%)%}%,]]=],
      end_key = "$",
      keys = "qwertyuiopzxcvbnmasdfghjkl",
      check_comma = true,
      highlight = "Search",
      highlight_grey = "Comment",
    },
  },
  config = function(_, opts)
    require("nvim-autopairs").setup(opts)
    -- Nota: no requiere integración manual con el motor de completado;
    -- blink.cmp gestiona el auto-cierre de paréntesis de forma nativa.
  end,
}

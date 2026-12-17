-- ===================================================================
-- blink.cmp - Autocompletado (v2)
-- ===================================================================

return {
  "saghen/blink.cmp",
  event = "VeryLazy",
  version = false, -- Usar rama main (v2)
  dependencies = {
    "saghen/blink.lib", -- Requerido por blink.cmp v2
    "rafamadriz/friendly-snippets", -- Colección de snippets
    "zbirenbaum/copilot.lua", -- Proveedor de GitHub Copilot
    "fang2hou/blink-copilot", -- Fuente de GitHub Copilot para blink.cmp
    {
      "L3MON4D3/LuaSnip", -- Motor de snippets
      version = "*",
      build = "make install_jsregexp", -- Instalar jsregexp para transformaciones
    },
  },
  build = function()
    -- Compilar el fuzzy matcher (usar `gb` en :Lazy para recompilar)
    require("blink.cmp").build():pwait()
  end,
  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = {
    keymap = {
      preset = "none",
      ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
      ["<C-e>"] = { "cancel", "fallback" },
      ["<CR>"] = { "accept", "fallback" },

      ["<C-k>"] = { "select_prev", "fallback" },
      ["<C-j>"] = { "select_next", "fallback" },
      ["<C-b>"] = { "scroll_documentation_up", "fallback" },
      ["<C-f>"] = { "scroll_documentation_down", "fallback" },

      -- Super Tab: navega el menú si está visible, si no salta entre snippets
      ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
      ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
    },

    completion = {
      documentation = {
        auto_show = true,
        auto_show_delay_ms = 200,
        window = { border = "rounded" },
      },
      ghost_text = { enabled = true },
      menu = {
        border = "rounded",
        draw = {
          columns = {
            { "kind_icon", "kind", gap = 1 },
            { "label", "label_description", gap = 1 },
            { "source_name" },
          },
        },
      },
    },

    signature = {
      enabled = true,
      window = { border = "rounded" },
    },

    snippets = { preset = "luasnip" },

    sources = {
      default = { "lsp", "path", "snippets", "buffer", "copilot" },
      providers = {
        copilot = {
          name = "copilot",
          module = "blink-copilot",
          score_offset = 100,
          async = true,
        },
      },
    },

    fuzzy = { implementation = "rust" },
  },
  config = function(_, opts)
    -- Cargar snippets de VSCode/friendly-snippets para LuaSnip
    require("luasnip.loaders.from_vscode").lazy_load()

    require("blink.cmp").setup(opts)
  end,
}

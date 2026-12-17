-- ===================================================================
-- GitHub Copilot - Proveedor de sugerencias para blink.cmp
-- ===================================================================

return {
  "zbirenbaum/copilot.lua",
  cmd = "Copilot",
  event = "VeryLazy",
  dependencies = {
    "williamboman/mason.nvim",
  },
  opts = {
    -- Deshabilitado: las sugerencias se muestran a través de blink.cmp
    suggestion = {
      enabled = false,
    },
    panel = {
      enabled = false,
    },
    -- Usar el binario de copilot-language-server instalado vía Mason
    -- en lugar del empaquetado con el plugin, para poder actualizarlo
    -- de forma independiente (:Mason / :MasonToolsUpdate)
    server = {
      type = "binary",
      custom_server_filepath = vim.fn.stdpath("data") .. "/mason/bin/copilot-language-server",
    },
  },
}

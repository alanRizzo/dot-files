-- ===================================================================
-- Gitsigns - Indicadores Git
-- ===================================================================

return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    signs = {
      add = { text = "▎" },
      change = { text = "▎" },
      delete = { text = "" },
      topdelete = { text = "" },
      changedelete = { text = "▎" },
      untracked = { text = "▎" },
    },

    on_attach = function(bufnr)
      local gs = package.loaded.gitsigns
      local keymap = vim.keymap.set
      local opts = { buffer = bufnr }

      -- Navegación entre hunks
      keymap("n", "]c", function()
        if vim.wo.diff then
          return "]c"
        end
        vim.schedule(function()
          gs.next_hunk()
        end)
        return "<Ignore>"
      end, vim.tbl_extend("force", opts, { expr = true, desc = "Siguiente cambio" }))

      keymap("n", "[c", function()
        if vim.wo.diff then
          return "[c"
        end
        vim.schedule(function()
          gs.prev_hunk()
        end)
        return "<Ignore>"
      end, vim.tbl_extend("force", opts, { expr = true, desc = "Cambio anterior" }))

      -- Acciones Git
      keymap("n", "<leader>gs", gs.stage_hunk, vim.tbl_extend("force", opts, { desc = "Agregar cambio (stage)" }))
      keymap("n", "<leader>gr", gs.reset_hunk, vim.tbl_extend("force", opts, { desc = "Descartar cambio" }))
      keymap("v", "<leader>gs", function()
        gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
      end, vim.tbl_extend("force", opts, { desc = "Agregar cambio (stage)" }))
      keymap("v", "<leader>gr", function()
        gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
      end, vim.tbl_extend("force", opts, { desc = "Descartar cambio" }))
      keymap("n", "<leader>gS", gs.stage_buffer, vim.tbl_extend("force", opts, { desc = "Agregar archivo (stage)" }))
      keymap(
        "n",
        "<leader>gu",
        gs.undo_stage_hunk,
        vim.tbl_extend("force", opts, { desc = "Deshacer stage de cambio" })
      )
      keymap(
        "n",
        "<leader>gR",
        gs.reset_buffer,
        vim.tbl_extend("force", opts, { desc = "Descartar cambios del archivo" })
      )
      keymap("n", "<leader>gp", gs.preview_hunk, vim.tbl_extend("force", opts, { desc = "Vista previa del cambio" }))
      keymap("n", "<leader>gb", function()
        gs.blame_line({ full = true })
      end, vim.tbl_extend("force", opts, { desc = "Ver blame de línea" }))
      keymap("n", "<leader>gd", gs.diffthis, vim.tbl_extend("force", opts, { desc = "Ver diferencias" }))
    end,
  },
}

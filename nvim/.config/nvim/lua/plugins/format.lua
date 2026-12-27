return {
  {
    -- Autoformat
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
      {
        "<leader>f",
        function()
          require("conform").format({ async = true, lsp_format = "fallback" })
        end,
        mode = "",
        desc = "Format buffer",
      },
    },
    opts = {
      notify_on_error = false,
      format_on_save = function(bufnr)
        -- Disable "format_on_save lsp_fallback for languages that don't
        -- have a well standardized coding style. You can add additional
        -- languages here or re-enable it for the disabled ones.
        local disable_filetypes = { c = false, cpp = false }
        if disable_filetypes[vim.bo[bufnr].filetype] then
          return nil
        else
          return {
            timeout_ms = 500,
            lsp_format = "fallback",
          }
        end
      end,
      formatters_by_ft = {
        lua = { "stylua" },
        markdown = { "markdownlint-cli2", "markdownlint", "prettierd" },
        cpp = { "clang-format" },
        cmake = { "cmake_format" },
        yaml = { "prettierd" },
      },
    },
    config = function()
      local ensure_installed = vim.tbl_keys(servers or {})

      vim.list_extend(ensure_installed, {
        "stylua",
        "markdownlint",
        "markdownlint-cli2",
        "prettierd",
      })
      require("mason-tool-installer").setup({ ensure_installed = ensure_installed })
      vim.cmd("MasonToolsInstall")
    end,
  },
  {
    "NMAC427/guess-indent.nvim",
    config = function()
      require('guess-indent').setup{}
    end,
  },
  {
    -- Indentation guides
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    opts = {},
  },
}

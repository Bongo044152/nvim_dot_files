return {
    -- mason + mason-lspconfig
    {
        "williamboman/mason.nvim",
        opts = {}
    },
    -- https://mason-registry.dev/registry/list
    {
        "williamboman/mason-lspconfig.nvim",
        opts = {
            ensure_installed = { "lua_ls", "clangd", "pyright", "cmake" },
        },
        dependencies = {
            "williamboman/mason.nvim",
            "neovim/nvim-lspconfig",
        }
    },

    -- nvim-cmp + cmp-nvim-lsp
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "hrsh7th/cmp-cmdline"
        },
        config = function()
            local cmp = require("cmp")
            cmp.setup({
                mapping = cmp.mapping.preset.insert({
                    ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Enter 選中
                    ["<Tab>"] = cmp.mapping.select_next_item(),
                    ["<S-Tab>"] = cmp.mapping.select_prev_item(),
                }),
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "buffer" },
                    { name = "path" },
                })
            })
        end
    },

    -- lspconfig
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp"
        },
        config = function()
            local lspconfig = require("lspconfig")
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            -- lua
            lspconfig.lua_ls.setup({
                capabilities = capabilities
            })
            -- c/c++
            lspconfig.clangd.setup({
                capabilities = capabilities
            })
            -- python
            lspconfig.pyright.setup({
                capabilities = capabilities
            })

            -- 小小 keymap
            vim.keymap.set('n', '<leader>h', vim.lsp.buf.hover, { desc = "LSP Hover" })
            vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, { desc = "LSP Code Action" })
            vim.diagnostic.config({
              virtual_text = true, -- 在行尾顯示錯誤
              signs = true,        -- 在行首顯示符號
              underline = true,    -- 在底下畫底線
            })
        end
    }
}

-- 對於 c 或 c++ 專案
-- 可以考慮使用 compile_commands.json <- 保證成功!
-- 最簡單有效的方式個人認為是使用 compile_flags.txt
-- 但是對於大型的 C 或 C++ 建議使用 cmake 搭配 bear 
-- 可以參考文章：https://www.reddit.com/r/neovim/comments/18rbvzf/lsp_does_not_want_to_find_library_header_files/
-- bear 在此：https://github.com/rizsotto/Bear

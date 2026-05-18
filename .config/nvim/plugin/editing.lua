Config.now_if_args(function()
    local ts_update = function() vim.cmd('TSUpdate') end
    Config.on_packchanged('nvim-treesitter', { 'update' }, ts_update, ':TSUpdate')

    vim.pack.add({
        "https://github.com/windwp/nvim-autopairs",
        "https://github.com/nvim-treesitter/nvim-treesitter",
    })

    require("nvim-autopairs").setup()
    require("nvim-treesitter").install({
        "c",
        "lua",
        "vim",
        "vimdoc",
        "query",
        "javascript",
        "typescript",
        "tsx",
        "html",
        "css",
        "scss",
        "svelte",
        "bash",
        "php",
        "glsl",
    })

    vim.api.nvim_create_autocmd("FileType", {
        callback = function()
            pcall(vim.treesitter.start)
        end,
    })
end)

Config.later(function()
    vim.pack.add({
        "https://github.com/stevearc/conform.nvim",
    })

    require("conform").setup({
        formatters_by_ft = {
            svelte = { "biome" },
            swift = { "swift_toolchain_format" },
            php = { "phpcbf" },
            scss = { "prettier" },
            sass = { "prettier" },
            css = { "prettier" },
            typescript = { "biome" },
            javascript = { "biome" },
            typescriptreact = { "biome" },
            javascriptreact = { "biome" },
            json = { "biome" },
            jsonc = { "biome" },
        },
        formatters = {
            swift_toolchain_format = {
                command = "swift",
                args = { "format", "format", "--assume-filename", "$FILENAME" },
                stdin = true,
            },
            phpcbf = {
                command = "phpcbf",
                args = {
                    "--standard=PSR12",
                    "$FILENAME",
                },
                stdin = false,
            },
            prettier = {
                command = "prettier",
                args = { "--stdin-filepath", "$FILENAME" },
            },
        },
        format_on_save = {
            timeout_ms = 500,
            lsp_format = "fallback",
        },
        notify_on_error = true,
    })
end)

return {
    {
        "NeogitOrg/neogit",

        dependencies = {
            "nvim-lua/plenary.nvim",

            -- Visualización avanzada de diferencias
            "sindrets/diffview.nvim",
        },

        cmd = "Neogit",

        keys = {
            {
                "<leader>gg",
                "<cmd>Neogit<cr>",
                desc = "Git: Open Neogit",
            },
        },

        config = function()

            require("neogit").setup({

                -- Configuración general
                kind = "tab",

                -- Actualización automática del buffer
                auto_refresh = true,

                -- Confirmaciones de operaciones importantes
                prompt_force_push = true,
                prompt_amend_commit = true,

                -- Resaltado de diferencias
                word_diff_highlight = true,
                treesitter_diff_highlight = true,

                -- Historial
                graph_style = "ascii",
                commit_order = "topo",

                -- Integración con Diffview
                integrations = {
                    diffview = true,
                },

                -- Ventana de edición de commits
                commit_editor = {
                    kind = "tab",
                    show_staged_diff = true,
                    spell_check = true,
                },

                -- Configuración del buffer de estado
                status = {
                    show_head_commit_hash = true,
                    recent_commit_count = 10,
                },

            })

        end,
    },
}

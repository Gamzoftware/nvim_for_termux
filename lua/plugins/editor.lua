return {

    {
        "nvim-lua/plenary.nvim",
        lazy = true,
    },

    {
        "nvim-telescope/telescope.nvim",

        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
        },

        config = function()

            local telescope = require("telescope")

            telescope.setup({})

            local builtin = require("telescope.builtin")

            vim.keymap.set("n", "<leader>ff",
                builtin.find_files)

            vim.keymap.set("n", "<leader>fg",
                builtin.live_grep)

            vim.keymap.set("n", "<leader>fb",
                builtin.buffers)

            vim.keymap.set("n", "<leader>fh",
                builtin.help_tags)

        end
    },

    {
        "nvim-neo-tree/neo-tree.nvim",

        branch = "v3.x",

        dependencies = {
            "nvim-lua/plenary.nvim",
            "MunifTanjim/nui.nvim",
            "nvim-tree/nvim-web-devicons",
        },

        config = function()

            require("neo-tree").setup({
                close_if_last_window = true,
                window = {
                    width = 30,
                }
            })

            vim.keymap.set(
                "n",
                "<leader>nt",
                "<cmd>Neotree toggle<CR>"
            )

            vim.schedule(function()
                vim.api.nvim_create_autocmd("BufEnter", {
                    callback = function(args)
                        local buf = args.buf
                        if vim.bo[buf].buftype == ""
                            and vim.bo[buf].filetype ~= "neo-tree"
                            and vim.bo[buf].filetype ~= ""
                            then
                            require("neo-tree.command").execute({
                                action = "close"
                            })
                        end
                    end
                })

                vim.api.nvim_create_autocmd(
                    {"BufDelete", "winClosed"},
                    {
                        callback = function(args)
                            local buffers = vim.api.nvim_list_bufs()
                            local has_active_buffers = false
            			    local is_neotree_open = false
                        
                            for i, buf in ipairs(buffers) do
	    		                if vim.bo[buf].filetype == "neo-tree" then
                			        is_neotree_open = true
			                    end

                                if vim.api.nvim_buf_is_valid(buf)
                                    and vim.api.nvim_buf_is_loaded(buf)
                                    and vim.bo[buf].buflisted
                                    and vim.bo[buf].filetype ~= ""
                                    then
                                        has_active_buffers = true
                                        break
                                end
                            end

                            if not is_neotree_open 
                                and not has_active_buffers 
                                then
                                require("neo-tree.command").execute({
                                    action = "show"
                                })
                            end
                        end     
                    }
                )
            end)
        end
    },

    {
        "nvim-lualine/lualine.nvim",

        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },

        config = function()
            require("lualine").setup({})
        end
    },

    {
        "lewis6991/gitsigns.nvim",

        config = function()
            require("gitsigns").setup({})
        end
    },

}

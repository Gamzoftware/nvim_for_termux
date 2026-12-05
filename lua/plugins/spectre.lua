vim.keymap.set(
    "n",
    "<leader>s",
    "<cmd>lua require('spectre').open()<CR>",
    { desc = "Open Spectre" }
)

return {
    "nvim-pack/nvim-spectre",
    dependencies = {
        "nvim-lua/plenary.nvim"
    },
    config = function()
        require("spectre").setup({
            open_cmd = "enew",
            is_open_target_win = false,
            lnum_for_results = true,
            mapping = {
                ["enter_file"] = {
                    map = "<CR>",
                    cmd = [[
                    <cmd>lua vim.g.entry = require("spectre.actions").get_current_entry()<CR>
                    <cmd>lua require("components.file_dialog").open_file(vim.g.entry.filename, vim.g.entry.lnum, vim.g.entry.col)<CR>
                    <cmd>lua vim.g.entry = nil<CR>
                    ]],
                    desc = "Open file at entry"
                }
            }
        })
    end
}

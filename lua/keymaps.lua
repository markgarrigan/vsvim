local keymap = vim.keymap

-- Esc to clear last search highlighting
keymap.set("n", "<Esc>", ":noh<CR>", {
    noremap = true,
    desc = "Clear last search highlighting"
})

-- Comment Lines
keymap.set("n", "<leader>/", ":CommentToggle<CR>", {
    noremap = true
})
keymap.set("x", "<leader>/", ":'<,'>CommentToggle<CR>", {
    noremap = true
})

if vim.g.vscode then
    vim.keymap.set("n", "<leader>f", "<Cmd>call VSCodeNotify('editor.action.formatDocument')<CR>")
    vim.keymap.set("n", "<leader>nh", "<Cmd>call VSCodeNotify('workbench.action.newGroupBelow')<CR>")
    vim.keymap.set("n", "<leader>nv", "<Cmd>call VSCodeNotify('workbench.action.newGroupRight')<CR>")
    -- Enable relative numbers in normal mode
    vim.api.nvim_create_autocmd("ModeChanged", {
        callback = function()
            if (vim.fn.mode() == 'n') then
                vim.cmd(':set relativenumber')
            else
                vim.cmd(':set norelativenumber')
            end
        end
    })
end

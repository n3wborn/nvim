---@type LazyPluginSpec
return {
    'stevearc/oil.nvim',
    event = 'VeryLazy',
    keys = {
        {
            '<leader>-',
            function()
                vim.cmd('vsplit')
                vim.cmd('vertical resize ' .. math.floor(vim.o.columns / 3))
                require('oil').open()
            end,
            desc = 'Open Oil (split)',
        },
        {
            '<leader>_',
            function()
                require('oil').toggle_float()
            end,
            desc = 'Open Oil (float)',
        },
    },
    ---@module 'oil'
    ---@type oil.SetupOpts
    opts = {
        default_file_explorer = true,
        keymaps = {
            ['g?'] = { 'actions.show_help', mode = 'n' },
            ['<CR>'] = 'actions.select',
            ['<C-v>'] = { 'actions.select', opts = { vertical = true } },
            ['<C-s>'] = { 'actions.select', opts = { horizontal = true } },
            ['<C-t>'] = { 'actions.select', opts = { tab = true } },
            ['<C-p>'] = 'actions.preview',
            ['<C-c>'] = { 'actions.close', mode = 'n' },
            ['<C-l>'] = 'actions.refresh',
            ['-'] = { 'actions.parent', mode = 'n' },
            ['_'] = { 'actions.open_cwd', mode = 'n' },
            ['`'] = { 'actions.cd', mode = 'n' },
            ['g~'] = { 'actions.cd', opts = { scope = 'tab' }, mode = 'n' },
            ['gs'] = { 'actions.change_sort', mode = 'n' },
            ['gx'] = 'actions.open_external',
            ['g.'] = { 'actions.toggle_hidden', mode = 'n' },
            ['g\\'] = { 'actions.toggle_trash', mode = 'n' },
        },
        -- Constrain the cursor to the editable parts of the oil buffer
        -- Set to `false` to disable, or "name" to keep it on the file names
        constrain_cursor = 'name', -- keep cursor on file names ()
        view_options = {
            show_hidden = true,
            ---@diagnostic disable-next-line: unused-local
            is_always_hidden = function(name, bufnr)
                -- hide what is never meant to be edited
                return name == 'lazy-lock.json'
            end,
            -- Sort file names with numbers in a more intuitive order for humans.
            -- Can be "fast", true, or false. "fast" will turn it off for large directories.
            natural_order = 'fast',
            case_insensitive = false,
            -- Customize the highlight group for the file name
            ---@diagnostic disable-next-line: unused-local
            highlight_filename = function(entry, is_hidden, is_link_target, is_link_orphan)
                return nil
            end,
        },
    },
}

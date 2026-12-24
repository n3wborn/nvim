local u = require('utils')
local aug = vim.api.nvim_create_augroup('my.config', { clear = true })

vim.api.nvim_create_autocmd('VimResized', {
    group = aug,
    callback = function()
        vim.cmd.wincmd('=')
    end,
    desc = 'Keep splits equally sized',
})

vim.api.nvim_create_autocmd({ 'InsertEnter', 'CmdlineEnter' }, {
    group = aug,
    callback = vim.schedule_wrap(function()
        vim.cmd.nohlsearch()
    end),
    desc = 'Remove search highlight',
})

vim.api.nvim_create_autocmd('FileType', {
    group = aug,
    pattern = {
        'gitsigns-blame',
        'git',
        'gitgraph',
        'checkhealth',
        'help',
        'lspinfo',
        'man',
        'Navbuddy',
        'notify',
        'PlenaryTestPopup',
        'qf',
        'spectre_panel',
        'startuptime',
        'quickfix',
        'lazy',
    },
    callback = function(event)
        local bufnr = event.buf
        vim.bo[bufnr].buflisted = false

        vim.keymap.set('n', 'q', '<cmd>close<CR>', {
            buf = bufnr,
            silent = true,
            desc = 'Close window',
        })
    end,
    desc = 'Configure special buffers',
})

vim.api.nvim_create_autocmd({ 'VimEnter', 'WinEnter', 'BufWinEnter' }, {
    group = aug,
    callback = function()
        vim.opt_local.cursorline = true
    end,
    desc = 'Enable cursorline in active window',
})

vim.api.nvim_create_autocmd('WinLeave', {
    group = aug,
    callback = function()
        if vim.bo.buftype ~= 'quickfix' then
            vim.opt_local.cursorline = false
        end
    end,
    desc = 'Disable cursorline when leaving window',
})

vim.api.nvim_create_autocmd('TextYankPost', {
    group = aug,
    callback = function()
        vim.hl.hl_op()
    end,
})

vim.api.nvim_create_autocmd('User', {
    group = aug,
    pattern = 'VeryLazy',
    callback = function()
        if vim.fn.argc() > 0 or vim.env.NVIM_SKIP_SESSION then
            return
        end

        vim.schedule(function()
            require('config.sessions').load()
        end)
    end,
    desc = 'Restore last current dir (or last) session',
})

u.command('ToggleFormatOnSave', function()
    vim.g.disable_autoformat = not vim.g.disable_autoformat
    vim.notify('format on save: ' .. (vim.g.disable_autoformat and 'disabled' or 'enabled'), vim.log.levels.INFO)
end, {
    desc = 'Toggle format on save',
})

-- taken from https://github.com/BurntSushi/dotfiles/blob/master/.config/nvim/lua/autos.lua
vim.api.nvim_create_autocmd({ 'FocusGained', 'BufEnter', 'BufWinEnter', 'CursorHold', 'CursorHoldI' }, {
    group = aug,
    callback = function()
        if vim.fn.mode() ~= 'c' then
            vim.cmd.checktime()
        end
    end,
    desc = 'Force reload of files that change on disk outside of vim (see also autoread in options.lua)',
})

vim.api.nvim_create_autocmd('FileChangedShellPost', {
    group = aug,
    callback = function()
        vim.cmd.echohl('WarningMsg')
        vim.cmd.echo([["File changed on disk. Buffer reloaded."]])
        vim.cmd.echohl('None')
    end,
    desc = 'Emits a warning if the file changed.',
})

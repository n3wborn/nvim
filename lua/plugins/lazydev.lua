---@type LazyPluginSpec
return {
    'folke/lazydev.nvim',
    ft = 'lua',
    cmd = 'LazyDev',
    opts = {
        library = {
            { path = 'snacks.nvim', words = { 'Snacks' } },
            -- 'lazy.nvim',
            { path = 'lazy.nvim', words = { 'Lazy' } },
            { path = 'nvim-lspconfig', words = { 'lspconfig' } },
            { path = 'celeste_comment.nvim', words = { 'Celeste' } },
            { path = 'atlas.nvim', words = { 'Atlas' } },
        },
    },
}

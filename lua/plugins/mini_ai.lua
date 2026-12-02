---@type LazyPluginSpec
return {
    'nvim-mini/mini.ai',
    event = 'VeryLazy',
    opts = {
        n_lines = 50,
        search_method = 'cover_or_nearest',
    },
}

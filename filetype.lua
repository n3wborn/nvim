vim.filetype.add({
    extension = {
        rasi = 'rasi',
        rofi = 'rasi',
        wofi = 'rasi',
        mdx = 'markdown.mdx',
        mdc = 'markdown',
    },

    filename = {
        ['docker-compose.yml'] = 'yaml.docker-compose',
        ['docker-compose.yaml'] = 'yaml.docker-compose',
        ['compose.yml'] = 'yaml.docker-compose',
        ['compose.yaml'] = 'yaml.docker-compose',
        ['.env'] = 'dotenv',
        ['vifmrc'] = 'vim',
        ['.tmux.conf'] = 'bash',
        ['.eslintrc.json'] = 'jsonc',
    },

    pattern = {
        ['.*%.gitconfig'] = 'gitconfig',
        ['compose%..*%.ya?ml'] = 'yaml.docker-compose',
        ['docker%-compose%..*%.ya?ml'] = 'yaml.docker-compose',
        ['.*%.twig'] = 'twig.html',
        ['tsconfig*.json'] = 'jsonc',
        ['.*/waybar/config'] = 'jsonc',
        ['.*/mako/config'] = 'dosini',
        ['.*/kitty/.*%.conf'] = 'bash',
        ['.*/hypr/.*%.conf'] = 'hyprlang',
        ['%.env%.[%w_.-]+'] = 'dotenv',
        ['.*%.log'] = 'log',
        ['.*%.conf'] = { 'conf', { priority = -1 } },
        ['.*'] = function(path, bufnr)
            return vim.bo[bufnr]
                    and vim.bo[bufnr].filetype ~= 'bigfile'
                    and path
                    and vim.fn.getfsize(path) > (1024 * 500 * 2) -- 500 * 2 KB (1 MB)
                    and 'bigfile'
                or nil
        end,
    },
})

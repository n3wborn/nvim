---@type LazyPluginSpec
return {
    'emrearmagan/atlas.nvim',
    event = { 'BufReadPost', 'BufNewFile', 'BufWritePre' },
    keys = {
        { '<leader>GG', '<cmd>:Atlas<cr>', desc = 'Open Atlas' },
    },
    dependencies = {
        'dlyongemallo/diffview-plus.nvim',
    },
    ---@type AtlasConfig
    opts = {
        providers = {
            ---@type AtlasGitHubConfig
            github = {
                -- hostname = "github.company.com", -- Defaults to GH_HOST, then github.com.
                cache_ttl = 300, -- Set to 0 to disable caching.
            },
            ---@type AtlasGitLabConfig
            gitlab = {
                base_url = 'https://gitlab.com',
                -- Personal Access Token with `api` scope:
                -- https://docs.gitlab.com/ee/user/profile/personal_access_tokens.html
                token = vim.env.GITLAB_TOKEN,
                cache_ttl = 300, -- Set to 0 to disable caching.
            },
        },
        issues = {
            github = {
                ---@type AtlasGitHubIssuesViewConfig[]
                views = {
                    {
                        name = 'Assigned',
                        key = '1',
                        layout = 'plain',
                        -- current_repo = true, -- Limit this view to the local repository.
                        search = 'assignee:@me is:open',
                    },
                    {
                        name = 'Created',
                        key = '2',
                        layout = 'compact',
                        search = 'author:@me is:open',
                    },
                    {
                        name = 'Mentions',
                        key = '3',
                        layout = 'plain',
                        search = 'mentions:@me is:open',
                    },
                },

                bookmarks = {
                    key = 'S', -- default
                    label = 'Search', -- default
                    items = {
                        ['Bugs'] = 'is:issue is:open type:Bug',
                        ['Good first issues'] = 'is:issue is:open label:"good first issue"',
                        ['Recently closed'] = 'is:issue is:closed author:@me sort:updated-desc',
                    },
                },
            },
            ---@type AtlasGitLabIssuesConfig
            gitlab = {
                ---@type AtlasGitLabIssuesViewConfig[]
                views = {
                    {
                        name = 'Assigned',
                        key = '1',
                        scope = 'assigned_to_me',
                        state = 'opened',
                        -- current_repo = true, -- Limit this view to the local repository.
                    },
                    {
                        name = 'Created',
                        key = '2',
                        scope = 'created_by_me',
                        state = 'opened',
                    },
                    {
                        name = 'All open',
                        key = '3',
                        scope = 'all',
                        state = 'opened',
                    },
                },

                bookmarks = {
                    key = 'S', -- default
                    label = 'Search', -- default
                    items = {
                        ['Closed'] = { scope = 'created_by_me', state = 'closed' },
                    },
                },
            },
        },
    },
}

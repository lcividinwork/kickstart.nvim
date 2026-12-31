return {
  'emrearmagan/atlas.nvim',
  dependencies = {
    'nvim-tree/nvim-web-devicons', -- optional but recommended
    'esmuellert/codediff.nvim', -- optional (PullRequest diff)
    'sindrets/diffview.nvim', -- optional; or "dlyongemallo/diffview-plus.nvim"
  },
  -- See Configuration below
  ---@type AtlasConfig
  opts = {
    {
      ui = {
        -- See Statusline below.
        statusline = { ... },
        -- "auto", "default", "snacks", or "fzf-lua".
        picker = 'auto',
        -- Make the main Atlas dashboard a listed buffer.
        listed_buffer = false,
      },

      providers = {
        ---@type AtlasBitbucketConfig
        bitbucket = {
          user = vim.env.BITBUCKET_USER,
          token = vim.env.BITBUCKET_TOKEN,
          cache_ttl = 300, -- Set to 0 to disable caching.
        },

        ---@type AtlasJiraConfig
        jira = {
          base_url = 'https://tafensw.atlassian.net',
          email = 'lewis.cividin@tafensw.edu.au', -- Required for basic authentication only.
          --- See: https://support.atlassian.com/atlassian-account/docs/manage-api-tokens-for-your-atlassian-account/
          token = 'your_jira_api_token',
          auth_method = 'basic', -- "basic" or "bearer", defaults to "basic". If using bearer, set `token` to your API token.
          api_type = 'cloud', -- either "cloud" or "server", defaults to "cloud". Cloud API is v3, server API is v2
          cache_ttl = 300, -- Set to 0 to disable caching.
        },
      },

      -- See Pulls Configuration below.
      pulls = {
        ---@type AtlasBitbucketPullsConfig
        bitbucket = {
          ---@type AtlasBitbucketViewConfig[]
          views = {
            {
              name = 'Me',
              key = 'M',
              layout = 'compact', -- "compact", "grouped", or "plain"
              -- current_repo = true, -- Remove repo:/project: targets from search when enabled.
              -- https://developer.atlassian.com/cloud/bitbucket/rest/#filter-and-sort-api-objects
              search = 'repo:your-workspace/standalone-repo project:your-workspace/CORE author.nickname = "Lewis.Cividin"',
            },
            {
              name = 'Team',
              key = '1',
              layout = 'grouped',
              search = 'project:your-workspace/TEAM destination.branch.name = "main"',
            },
          },

          bookmarks = {
            key = 'S', -- default
            label = 'Search', -- default
            items = {
              ['Atlas'] = {
                layout = 'grouped',
                search = 'repo:your-workspace/atlas project:your-workspace/ATLAS title ~ "atlas"',
              },
            },
          },
        },
      },
      -- See Issue Configuration below.
      issues = {},
    },
  },
}

return {
  "folke/snacks.nvim",
  opts = {
    dashboard = {
      preset = {
        -- This is your custom ASCII Art header
        header = [[
    ██████╗   █████╗  ███████╗ ██╗
    ██╔══██╗ ██╔══██╗ ██╔════╝ ██║
    ██████╔╝ ███████║ █████╗   ██║
    ██╔══██╗ ██╔══██║ ██╔══╝   ██║
    ██║  ██║ ██║  ██║ ██║      ██║
    ╚═╝  ╚═╝ ╚═╝  ╚═╝ ╚═╝      ╚═╝
      [@rafiathallah3]
        ]],
        -- Optional: Stylize the logo (makes it blue/purple/etc)
        -- You can change "Special" to "Number", "String", or "Function" for different colors
      },
      -- This section defines the colors for the dashboard
      -- We force the header to use a specific highlight group
      sections = {
        {
          section = "header",
          action = function()
            local colors = { "String", "Number", "Float", "Function", "Special" }
            -- Pick a random color group
            local hl = colors[math.random(#colors)]
            vim.api.nvim_set_hl(0, "SnacksDashboardHeader", { link = hl })
          end,
        },
        { section = "keys", gap = 1, padding = 1 },
        { section = "startup" },
      },
    },
  },
}

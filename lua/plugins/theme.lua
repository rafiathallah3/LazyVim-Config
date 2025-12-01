return {
  -- 1. Install the Catppuccin Theme
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      flavour = "latte", -- This forces the light theme
      transparent_background = true, -- Optional: matches your WezTerm transparency
    },
  },

  -- 2. Configure LazyVim to load it by default
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin",
    },
  },
}

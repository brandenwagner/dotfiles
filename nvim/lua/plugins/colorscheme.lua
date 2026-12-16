-- Sealing Wax colorscheme, shared by the nvim and nvim-notes profiles
-- (nvim-notes/lua/plugins/colorscheme.lua is a symlink to this file).
return {
  -- Configure LazyVim to load catppuccin, recolored as Sealing Wax.
  -- Same palette (and catppuccin color names) as starship's sealing_wax
  -- palette and tmux/sealing-wax.conf; matches ghostty/themes/Sealing Wax.
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      flavour = "mocha",
      transparent_background = true,
      color_overrides = {
        mocha = {
          base = "#1e1b16", -- night paper
          mantle = "#161310", -- paper-deep
          crust = "#110f0c",
          surface0 = "#262219", -- paper-raised
          surface1 = "#3a3328", -- hairline
          surface2 = "#4a4030",
          overlay0 = "#5e5648",
          overlay1 = "#8c7f69", -- taupe-light
          overlay2 = "#a89a82", -- taupe
          subtext0 = "#c7bca0", -- ink-secondary
          subtext1 = "#dcd3bc",
          text = "#dcd3bc", -- ghostty foreground
          lavender = "#c9756e", -- oxblood
          pink = "#b89757", -- brass
          red = "#e3a39d", -- oxblood-light
          maroon = "#c7bca0",
          mauve = "#a87f93",
          yellow = "#d4b679",
          peach = "#d4b679",
          green = "#6fa06f",
          teal = "#7fa39b",
          sky = "#a3c2bb",
          sapphire = "#a5b6c8",
          blue = "#8197ab", -- slate
          flamingo = "#e3a39d",
          rosewater = "#c7bca0",
        },
      },
      custom_highlights = function()
        return {
          Visual = { bg = "#4a2a26", style = {} }, -- ghostty selection
          Cursor = { fg = "#1e1b16", bg = "#c9756e" },
        }
      end,
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      -- Not "catppuccin": nvim 0.12 ships a built-in colorscheme by that name
      -- that shadows the plugin, so the overrides above would never apply.
      colorscheme = "catppuccin-mocha",
    },
  },
}

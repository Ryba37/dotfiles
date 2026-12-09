local M = {}

M.base_30 = {
  white = "#c9cdd1",
  darker_black = "#16181a",
  black = "#1b1d20",
  black2 = "#212327",
  one_bg = "#25282c",
  one_bg2 = "#2e3236",
  one_bg3 = "#373b40",
  grey = "#42464c",
  grey_fg = "#4f545a",
  grey_fg2 = "#5a5f66",
  light_grey = "#686e75",
  red = "#d9605a",
  baby_pink = "#e09aa8",
  pink = "#d48a9c",
  line = "#2a2d31",
  green = "#a9b57f",
  vibrant_green = "#b9c48e",
  nord_blue = "#8aa2b8",
  blue = "#98aec2",
  yellow = "#dcc08a",
  sun = "#e6cd99",
  purple = "#c98a9f",
  dark_purple = "#a86a80",
  teal = "#8fb3a8",
  orange = "#d8956a",
  cyan = "#9cbfb5",
  statusline_bg = "#1f2124",
  lightbg = "#2e3236",
  pmenu_bg = "#a9b57f",
  folder_bg = "#98aec2",
}

M.base_16 = {
  base00 = "#1b1d20",
  base01 = "#25282c",
  base02 = "#2e3236",
  base03 = "#6a7078",
  base04 = "#8a9096",
  base05 = "#c9cdd1",
  base06 = "#d7dadd",
  base07 = "#e4e6e8",
  base08 = "#d9605a",
  base09 = "#d8956a",
  base0A = "#dcc08a",
  base0B = "#a9b57f",
  base0C = "#9cbfb5",
  base0D = "#98aec2",
  base0E = "#d48a9c",
  base0F = "#b07a5e",
}

M.type = "dark"

M = require("base46").override_theme(M, "ilawka")

return M

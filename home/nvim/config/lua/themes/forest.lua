
local M = {}

M.base_30 = {
  white = "#d3c6aa",
  darker_black = "#232a2e",
  black = "#293136",
  black2 = "#323c41",
  one_bg = "#343f44",
  one_bg2 = "#3d484d",
  one_bg3 = "#475258",
  grey = "#4f585e",
  grey_fg = "#859289",
  grey_fg2 = "#9da9a0",
  light_grey = "#a7c080",

  red = "#e67e80",
  baby_pink = "#e69875",
  pink = "#d699b6",
  line = "#3d484d",

  green = "#a7c080",
  vibrant_green = "#83c092",
  nord_blue = "#7fbbb3",
  blue = "#7fbbb3",
  seablue = "#83b6af",

  yellow = "#dbbc7f",
  sun = "#eacb8a",
  purple = "#d699b6",
  dark_purple = "#b87d9b",
  teal = "#83c092",
  orange = "#e69875",
  cyan = "#87c095",

  statusline_bg = "#323c41",
  lightbg = "#343f44",
  pmenu_bg = "#a7c080",
  folder_bg = "#7fbbb3",
}

M.base_16 = {
  base00 = "#293136",
  base01 = "#323c41",
  base02 = "#343f44",
  base03 = "#475258",
  base04 = "#859289",
  base05 = "#d3c6aa",
  base06 = "#e4d8b8",
  base07 = "#f2efdf",

  base08 = "#e67e80",
  base09 = "#e69875",
  base0A = "#dbbc7f",
  base0B = "#a7c080",
  base0C = "#83c092",
  base0D = "#7fbbb3",
  base0E = "#d699b6",
  base0F = "#9da9a0",
}

M.type = "dark"

M = require("base46").override_theme(M, "everforest")

return M


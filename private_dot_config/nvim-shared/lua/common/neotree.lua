----------------------------------------------------------------------
-- neo-tree.nvim spec shared by the IDE and prose profiles.
--
-- This deliberately lives outside `common.plugins`: that layer is auto-
-- imported by *every* profile, including the dependency-light commit
-- profile, which ships no file browser. Profiles opt in by returning
-- this module from their own `lua/plugins/neotree.lua`:
--
--   return require("common.neotree")
--
-- `position = "float"` makes neo-tree open as a floating window instead
-- of a sidebar, so every `:Neotree` invocation is a floating browser.
----------------------------------------------------------------------

return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons",
    "MunifTanjim/nui.nvim",
  },
  opts = {
    position = "float",
  },
}

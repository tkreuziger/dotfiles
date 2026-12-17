----------------------------------------------------------------------
-- Seamless C-h/j/k/l navigation between Neovim splits and tmux panes.
--
-- Works together with the `is_vim` bindings in the tmux config: the
-- plugin moves between Neovim windows and, when there is no window in
-- that direction, asks tmux to change pane.
----------------------------------------------------------------------

return {
    {
        "christoomey/vim-tmux-navigator",
        lazy = false,
        init = function()
            -- Don't wrap around when we hit the edge of the Neovim
            -- windows. Instead, let the plugin forward to tmux.
            vim.g.tmux_navigator_no_wrap = 1
        end,
    },
}

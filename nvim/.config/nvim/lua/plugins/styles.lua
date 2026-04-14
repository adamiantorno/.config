
return {
	-- colorscheme: rose-pine (active)
	{
		"rose-pine/neovim",
		name = "rose-pine",
		lazy = false,
		priorirty = 1000,
		config = function()
			require("rose-pine").setup({
				styles = {
					transparency = true
				}
			})
			vim.cmd.colorscheme("rose-pine")
		end
	},
    -- status bar
    {
        "nvim-lualine/lualine.nvim",
        opts = {
            options = {
                theme = "auto",
            }
        }
    },

}

return {
	-- rose-pine (active)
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
    {
        "nvim-tree/nvim-web-devicons",
        opts = {}
    }
}

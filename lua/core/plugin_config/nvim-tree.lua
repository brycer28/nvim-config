vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("nvim-tree").setup({
	view = {
		width = 30,
		side = "left",
	},
	actions = {
		open_file = {
			quit_on_open = false,
			resize_window = true,
            window_picker = {
                enable = true,
            }
		},
	},
	on_attach = function(bufnr)
		local api = require("nvim-tree.api")

		local function opts(desc)
			return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true }
		end

		vim.keymap.set("n", "<CR>", api.node.open.edit, opts("Open file"))
		vim.keymap.set("n", "r", api.tree.change_root_to_node, opts("Change root to node"))
		vim.keymap.set("n", "h", api.node.navigate.parent_close, opts("Close directory"))
		vim.keymap.set("n", "l", api.node.open.edit, opts("Open file"))
        vim.keymap.set("n", "a", api.fs.create, opts("Create file or directory"))
	end,
})

vim.keymap.set("n", "<C-n>", ":NvimTreeFindFileToggle<CR>")

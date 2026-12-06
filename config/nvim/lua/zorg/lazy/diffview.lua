--[[ NOTES
Commands
  :DiffviewOpen                  working tree vs index (during a merge: conflict list + 3-way resolver)
  :DiffviewOpen --staged         staged changes
  :DiffviewOpen HEAD~3           working tree vs commit
  :DiffviewOpen main...HEAD      PR-style: changes on this branch since fork point
  :DiffviewFileHistory %         history of current file
  :'<,'>DiffviewFileHistory      history of visual-selected lines (visual mode: <leader>gh)
  :DiffviewClose                 close (also <leader>gq)

Conflict resolution (merge view)
  ]x / [x                        next / prev conflict
  <leader>co / ct / cb / ca      pick ours / theirs / base / all for conflict under cursor
  <leader>cO / cT / cB / cA      same, for whole file
  dx                             delete conflict region
  then stage the file (file panel: `-`) to mark resolved

File panel
  - or s                         stage / unstage entry
  S / U                          stage all / unstage all
  X                              restore (discard) entry
  <tab> / <s-tab>                next / prev entry
  <leader>b / <leader>e          toggle / focus panel
  R                              refresh
  g?                             show all keymaps
]]

return {
	-- original: "sindrets/diffview.nvim" (slow-moving); this fork is more active
	"dlyongemallo/diffview.nvim",
	enabled = true,
	dependencies = { "nvim-lua/plenary.nvim" },
	cmd = {
		"DiffviewOpen",
		"DiffviewClose",
		"DiffviewFileHistory",
		"DiffviewToggleFiles",
		"DiffviewFocusFiles",
		"DiffviewRefresh",
	},
	keys = {
		{ "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Diffview: working tree" },
		{ "<leader>gD", "<cmd>DiffviewOpen --staged<cr>", desc = "Diffview: staged" },
		{ "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "Diffview: file history" },
		{ "<leader>gh", ":DiffviewFileHistory<cr>", mode = "x", desc = "Diffview: selected lines history" },
		{ "<leader>gH", "<cmd>DiffviewFileHistory<cr>", desc = "Diffview: branch history" },
		{ "<leader>gq", "<cmd>DiffviewClose<cr>", desc = "Diffview: close" },
	},
	opts = {
		enhanced_diff_hl = true,
		view = {
			-- 3-way layout for conflicts: ours | base | theirs on top, result below
			-- conflict keys: <leader>co ours, <leader>ct theirs, <leader>cb base, <leader>ca all
			merge_tool = {
				layout = "diff3_mixed",
				disable_diagnostics = true,
			},
		},
	},
}

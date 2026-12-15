return {
	"Yu-Leo/blame-column.nvim",
	---@module 'blame-column'
	---@type blameColumn.Opts
	---@diagnostic disable-next-line: missing-fields
	opts = {
		datetime_format = "%Y-%m-%d",
		---@diagnostic disable-next-line: missing-fields
		commit_info = {
			datetime_format = "%Y-%m-%d %H:%M:%S"
		}
	},
	cmd = "BlameColumnToggle",
}

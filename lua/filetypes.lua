vim.filetype.add({
	filename = {
		[".gitlab-ci.yml"] = "yaml.gitlab",
		["template.yml"] = "yaml.gitlab",
		["template.yaml"] = "yaml.gitlab",
	},
})

vim.treesitter.language.register("yaml", "yaml.gitlab")

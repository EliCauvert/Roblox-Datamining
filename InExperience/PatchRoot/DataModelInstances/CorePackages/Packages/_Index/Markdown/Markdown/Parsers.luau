-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Module = {
	CommonMark = nil,
	RobloxMarkdown = nil,
	CommonMarkComplianceParser = require(script.CommonMarkComplianceParser),
	WikiMarkdownParser = require(script.WikiMarkdownParser)
}
require(script.Parent.lazyMembers)(Module, {
	CommonMark = function()
		return require(script.CommonMark.RendererParser)
	end,
	RobloxMarkdown = function()
		return require(script.RobloxMarkdown.RendererParser)
	end
})

return Module
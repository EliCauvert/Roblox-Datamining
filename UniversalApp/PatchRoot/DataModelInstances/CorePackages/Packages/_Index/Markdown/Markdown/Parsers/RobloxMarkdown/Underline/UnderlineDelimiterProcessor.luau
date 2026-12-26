-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CommonMarkModule = require(script:FindFirstAncestor("Markdown").Parent.CommonMark)
local UnderlineModule = require(script.Parent.Underline)

return {
	new = function()
		-- upvalues: CommonMarkModule (copy), UnderlineModule (copy)
		return CommonMarkModule.Parser.Delimiter.EmphasisLikeDelimiterProcessor.new(95, { minLength = 2, createStrongEmphasis = UnderlineModule })
	end
}
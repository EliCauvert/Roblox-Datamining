-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.node.Delimited)
local NodeModule = require(CommonMark.node.Node)

return function(ClosingDelimiter)
	-- upvalues: NodeModule (copy)
	local StrongEmphasis = NodeModule.new("StrongEmphasis", false)
	StrongEmphasis.openingDelimiter = ClosingDelimiter
	StrongEmphasis.closingDelimiter = ClosingDelimiter
	
	return StrongEmphasis
end
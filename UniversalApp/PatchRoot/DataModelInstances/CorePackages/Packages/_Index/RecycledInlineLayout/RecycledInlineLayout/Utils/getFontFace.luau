-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FoundationModule = require(script:FindFirstAncestor("RecycledInlineLayout").Parent.Foundation)

return function(p1)
	-- upvalues: FoundationModule (copy)
	return (FoundationModule.Utility.normalizeFontFace(p1 and p1.Font))
end
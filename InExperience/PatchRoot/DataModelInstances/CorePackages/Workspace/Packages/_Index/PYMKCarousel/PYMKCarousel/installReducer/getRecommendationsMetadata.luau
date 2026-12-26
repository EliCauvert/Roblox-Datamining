-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GetDeepValueFunction = require(script:FindFirstAncestor("PYMKCarousel").dependencies).SocialLibraries.Dictionary.getDeepValue

return function(p1, p2)
	-- upvalues: GetDeepValueFunction (copy)
	return GetDeepValueFunction(p1, string.format("metadata.%s", p2)) or {}
end
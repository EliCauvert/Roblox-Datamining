-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local SocialLuaAnalytics = script:FindFirstAncestor("SocialLuaAnalytics")
local CryoModule = require(SocialLuaAnalytics.Parent.Cryo)
local EventTypes = require(SocialLuaAnalytics.Analytics.Enums).EventTypes

return function(p1, p2): string
	-- upvalues: EventTypes (copy), CryoModule (copy)
	local p3 = p2 or {}
	
	return table.concat(CryoModule.Dictionary.values({
		p1 or EventTypes.LoadingTime,
		p3.fetch,
		if p3.nextPage then "nextPage" else nil,
		p3.status
	}), "_")
end
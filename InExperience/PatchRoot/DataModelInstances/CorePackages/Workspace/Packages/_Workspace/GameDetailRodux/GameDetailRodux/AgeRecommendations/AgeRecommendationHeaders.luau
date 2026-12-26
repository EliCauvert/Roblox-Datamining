-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GameDetailRodux = script:FindFirstAncestor("GameDetailRodux")
local CryoModule = require(GameDetailRodux.Parent.Cryo)
local SetAgeRecommendationHeadersModule = require(GameDetailRodux.AgeRecommendations.SetAgeRecommendationHeaders)

return function(p1, p2)
	-- upvalues: SetAgeRecommendationHeadersModule (copy), CryoModule (copy)
	local p3 = p1 or {}
	
	if p2.type == SetAgeRecommendationHeadersModule.name then
		p3 = CryoModule.Dictionary.join(p3, {
			headerDisplayName = p2.headerDisplayName,
			headerDisplayNameShort = p2.headerDisplayNameShort
		})
	end
	return p3
end
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local GameDetailRodux = script:FindFirstAncestor("GameDetailRodux")
local CryoModule = require(GameDetailRodux.Parent.Cryo)
local SetAgeRecommendationModule = require(GameDetailRodux.AgeRecommendations.SetAgeRecommendation)

return function(p1, p2)
	-- upvalues: SetAgeRecommendationModule (copy), CryoModule (copy)
	local p3 = p1 or {}
	
	if p2.type == SetAgeRecommendationModule.name then
		p3 = CryoModule.Dictionary.join(p3, { [p2.universeId] = p2.ageRecommendationDetails })
	end
	return p3
end
-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local GetOffersForKeyModule = require(InExperienceOffers.Utils.getOffersForKey)
local _ = require(InExperienceOffers.Types)

return function(p1, List): boolean
	-- upvalues: GetOffersForKeyModule (copy)
	for _, Value in List do
		if GetOffersForKeyModule(p1, Value) ~= nil then
			return true
		end
	end
	return false
end
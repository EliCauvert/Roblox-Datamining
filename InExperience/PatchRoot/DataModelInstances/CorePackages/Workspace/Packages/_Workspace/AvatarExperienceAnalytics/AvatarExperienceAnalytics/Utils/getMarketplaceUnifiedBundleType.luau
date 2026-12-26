-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local BundleTypeIdStrings = require(Parent.AvatarExperienceModel).Constants.BundleTypeIdStrings
local UnifiedEventEnumsModule = require(Parent.UnifiedEventEnums)

return function(p1)
	-- upvalues: UnifiedEventEnumsModule (copy), BundleTypeIdStrings (copy)
	if p1 == nil then
		return nil
	else
		return UnifiedEventEnumsModule.toMarketplaceBundleType(tonumber(p1) or tonumber(BundleTypeIdStrings[p1]))
	end
end
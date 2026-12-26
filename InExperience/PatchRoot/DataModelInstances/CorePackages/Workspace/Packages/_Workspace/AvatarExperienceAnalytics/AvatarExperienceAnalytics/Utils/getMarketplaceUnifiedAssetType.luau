-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local UnifiedEventEnumsModule = require(script:FindFirstAncestor("AvatarExperienceAnalytics").Parent.UnifiedEventEnums)

return function(p1)
	-- upvalues: UnifiedEventEnumsModule (copy)
	if p1 == nil then
		return nil
	else
		return UnifiedEventEnumsModule.toAssetType((tonumber(p1)))
	end
end
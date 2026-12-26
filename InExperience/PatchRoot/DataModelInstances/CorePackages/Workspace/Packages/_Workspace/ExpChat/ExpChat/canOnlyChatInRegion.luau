-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("ExpChat").Parent
local FFlagAEGIS2UseGuacToShowEnabledMessage = require(Parent.SharedFlags).FFlagAEGIS2UseGuacToShowEnabledMessage
local UniversalAppPolicyModule = if FFlagAEGIS2UseGuacToShowEnabledMessage then require(Parent.UniversalAppPolicy) else nil

return function()
	-- upvalues: FFlagAEGIS2UseGuacToShowEnabledMessage (copy), UniversalAppPolicyModule (ref)
	if FFlagAEGIS2UseGuacToShowEnabledMessage then
		return UniversalAppPolicyModule.getAppFeaturePolicies().getInCommsRegionBubble()
	else
		return false
	end
end
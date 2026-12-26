-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local GetMomentsCapabilitiesFunction = require(script.Parent.Parent.Parent.MomentsCommon).Stores.GetMomentsCapabilities
local CaptureServiceEnableXExperiencePostingApisEngineFeature = game:GetEngineFeature("CaptureServiceEnableXExperiencePostingApis")

return function()
	-- upvalues: CaptureServiceEnableXExperiencePostingApisEngineFeature (copy), GetMomentsCapabilitiesFunction (copy)
	return CaptureServiceEnableXExperiencePostingApisEngineFeature and GetMomentsCapabilitiesFunction(false).getCanCreateMoments(false)
end
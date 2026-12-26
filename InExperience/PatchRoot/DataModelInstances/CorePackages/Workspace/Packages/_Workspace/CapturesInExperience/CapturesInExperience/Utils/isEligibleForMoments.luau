-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local _ = require(Parent.installReducer.MomentsEligibility)
local FFlagCapturesCarouselMomentsButtonModule = require(Parent.Flags.FFlagCapturesCarouselMomentsButton)
local GetMomentsCapabilitiesFunction = require(Parent1.MomentsCommon).Stores.GetMomentsCapabilities
local CaptureServiceEnableXExperiencePostingApisEngineFeature = game:GetEngineFeature("CaptureServiceEnableXExperiencePostingApis")

return function(p1, p2): boolean
	-- upvalues: CaptureServiceEnableXExperiencePostingApisEngineFeature (copy), GetMomentsCapabilitiesFunction (copy), FFlagCapturesCarouselMomentsButtonModule (copy)
	return if CaptureServiceEnableXExperiencePostingApisEngineFeature and GetMomentsCapabilitiesFunction(false).getCanCreateMoments(false) then p1.byUniverseId[if FFlagCapturesCarouselMomentsButtonModule and p2 then p2 else game.GameId] == true else false
end
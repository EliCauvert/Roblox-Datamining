local Parent = script:FindFirstAncestor("Moments").Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
local ReactModule = require(Parent.React)
local FStringMomentsFeedMuteIxpLayer = require(Parent.SharedFlags).FStringMomentsFeedMuteIxpLayer
local UseIsSettledActiveMomentModule = require(script.Parent.useIsSettledActiveMoment)

return function()
	-- upvalues: UseIsSettledActiveMomentModule (copy), ReactModule (copy), MomentsCommonModule (copy), FStringMomentsFeedMuteIxpLayer (copy)
	local UseIsSettledActiveMomentModuleResult = UseIsSettledActiveMomentModule()
	local UseRefResult = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseIsSettledActiveMomentModuleResult (copy), MomentsCommonModule (upval), FStringMomentsFeedMuteIxpLayer (upval)
		local Current = UseRefResult.current
		UseRefResult.current = UseIsSettledActiveMomentModuleResult
		
		if UseIsSettledActiveMomentModuleResult and not Current then
			MomentsCommonModule.Utils.logMomentsLayerExposure(FStringMomentsFeedMuteIxpLayer)
		end
	end, { UseIsSettledActiveMomentModuleResult })
end
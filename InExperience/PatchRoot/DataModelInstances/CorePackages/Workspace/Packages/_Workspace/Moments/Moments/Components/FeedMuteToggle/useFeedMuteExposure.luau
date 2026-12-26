-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
local ReactModule = require(Parent.React)
local FStringMomentsFeedMuteIxpLayerModule = require(Moments.Flags.FStringMomentsFeedMuteIxpLayer)
local UseIsSettledActiveMomentModule = require(script.Parent.useIsSettledActiveMoment)

return function()
	-- upvalues: UseIsSettledActiveMomentModule (copy), ReactModule (copy), MomentsCommonModule (copy), FStringMomentsFeedMuteIxpLayerModule (copy)
	local UseIsSettledActiveMomentModuleResult = UseIsSettledActiveMomentModule()
	local UseRefResult = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseIsSettledActiveMomentModuleResult (copy), MomentsCommonModule (upval), FStringMomentsFeedMuteIxpLayerModule (upval)
		local Current = UseRefResult.current
		UseRefResult.current = UseIsSettledActiveMomentModuleResult
		
		if UseIsSettledActiveMomentModuleResult and not Current then
			MomentsCommonModule.Utils.logMomentsLayerExposure(FStringMomentsFeedMuteIxpLayerModule)
		end
	end, { UseIsSettledActiveMomentModuleResult })
end
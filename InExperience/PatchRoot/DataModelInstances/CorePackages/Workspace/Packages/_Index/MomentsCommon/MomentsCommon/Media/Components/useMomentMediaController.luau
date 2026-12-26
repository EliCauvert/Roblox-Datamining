-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(MomentsCommon.Media.MediaTypes)
local MediaPreloadProviderModule = require(MomentsCommon.Media.Components.MediaPreloadProvider)
local UseSignalStateFunction = SignalsReactModule.useSignalState

return function(p1)
	-- upvalues: MediaPreloadProviderModule (copy), ReactModule (copy), SignalsModule (copy), UseSignalStateFunction (copy)
	local UseMediaControllerProviderResult = MediaPreloadProviderModule.useMediaControllerProvider()
	
	return UseSignalStateFunction((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), UseMediaControllerProviderResult (copy), p1 (copy)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: UseMediaControllerProviderResult (upval), p1 (upval)
			return if UseMediaControllerProviderResult == nil then nil else UseMediaControllerProviderResult.getControllerMap(p2)[p1]
		end)
	end, { UseMediaControllerProviderResult, p1 })))
end